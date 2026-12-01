<?php

namespace App\Services;

use App\Models\Option;
use App\Models\Question;
use App\Models\Result;
use App\Models\ResultAnswer;
use App\Models\Subject;
use App\Models\User;
use Exception;
use Illuminate\Support\Facades\DB;

class ExamService
{
    public function startExam(User $student, int $subjectId): array
    {
        $subject = Subject::with('department')->findOrFail($subjectId);

        if ($student->department_id !== $subject->department_id || $student->level !== $subject->level) {
            throw new Exception('هذه المادة غير متاحة لقسمك أو مستواك الدراسي.', 403);
        }

        $alreadyTaken = Result::where('student_id', $student->id)
            ->where('subject_id', $subject->id)
            ->exists();

        if ($alreadyTaken) {
            throw new Exception('لقد قمت بأداء هذا الامتحان مسبقاً ولا يمكن إعادته.', 400);
        }

        $questions = Question::where('subject_id', $subject->id)
            ->with('options')
            ->inRandomOrder()
            ->limit($subject->exam_questions_count)
            ->get();

        if ($questions->count() < $subject->exam_questions_count) {
            throw new Exception('بنك الأسئلة لهذه المادة غير مكتمل حالياً.', 400);
        }

        $formattedQuestions = $questions->map(function ($question) {
            return [
                'id' => $question->id,
                'question_text' => $question->question_text,
                'difficulty' => $question->difficulty,
                'options' => $question->options->shuffle()->values(), // is_correct مخفي من الـ Model
            ];
        });

        return [
            'subject' => [
                'id' => $subject->id,
                'name' => $subject->name,
                'duration_minutes' => $subject->duration_minutes,
                'questions_count' => $subject->exam_questions_count,
            ],
            'questions' => $formattedQuestions,
        ];
    }

    public function submitExam(User $student, int $subjectId, array $answers): Result
    {
        $subject = Subject::findOrFail($subjectId);

        $alreadyTaken = Result::where('student_id', $student->id)
            ->where('subject_id', $subject->id)
            ->exists();

        if ($alreadyTaken) {
            throw new Exception('تم تسليم هذا الامتحان مسبقاً.', 400);
        }

        return DB::transaction(function () use ($student, $subject, $answers) {
            $score = 0;
            $answerRecords = [];

            foreach ($answers as $item) {
                $questionId = $item['question_id'];
                $selectedOptionId = $item['selected_option_id'] ?? null;

                $isCorrect = false;
                if ($selectedOptionId) {
                    $isCorrect = Option::where('id', $selectedOptionId)
                        ->where('question_id', $questionId)
                        ->whereHas('question', fn($q) => $q->where('subject_id', $subject->id))
                        ->where('is_correct', true)
                        ->exists();
                }

                if ($isCorrect) {
                    $score++;
                }

                $answerRecords[] = [
                    'question_id' => $questionId,
                    'selected_option_id' => $selectedOptionId,
                ];
            }

            $result = Result::create([
                'student_id' => $student->id,
                'subject_id' => $subject->id,
                'score' => $score,
                'total_questions' => $subject->exam_questions_count,
            ]);

            foreach ($answerRecords as $record) {
                ResultAnswer::create([
                    'result_id' => $result->id,
                    'question_id' => $record['question_id'],
                    'selected_option_id' => $record['selected_option_id'],
                ]);
            }

            return $result->load('subject');
        });
    }
}