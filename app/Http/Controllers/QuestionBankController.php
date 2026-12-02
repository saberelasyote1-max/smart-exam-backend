<?php

namespace App\Http\Controllers;

use App\Models\Question;
use App\Models\Subject;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;

class QuestionBankController extends Controller
{
    // 1. عرض كل أسئلة مادة معينة
    public function indexBySubject(Request $request, $subjectId)
    {
        $subject = Subject::findOrFail($subjectId);

        $query = $subject->questions()->with('options')->orderBy('id', 'asc');

        if ($request->filled('difficulty') && in_array($request->difficulty, ['easy', 'medium', 'hard'])) {
            $query->where('difficulty', $request->difficulty);
        }

        $questions = $query->get();

        // إظهار الإجابة الصحيحة للأدمن فقط في بنك الأسئلة
        $questions->each(function ($question) {
            $question->options->makeVisible('is_correct');
        });

        return response()->json([
            'subject' => [
                'id' => $subject->id,
                'name' => $subject->name,
            ],
            'total_questions' => $questions->count(),
            'data' => $questions,
        ], 200);
    }

    // 2. إضافة سؤال واحد يدوياً لمادة معينة
    public function store(Request $request)
    {
        $validated = $request->validate([
            'subject_id' => 'required|exists:subjects,id',
            'question_text' => 'required|string',
            'difficulty' => 'nullable|in:easy,medium,hard',
            'options' => 'required|array|min:2',
            'options.*.text' => 'required_without:options.*.option_text|string',
            'options.*.option_text' => 'required_without:options.*.text|string',
            'options.*.is_correct' => 'required|boolean',
        ]);

        $correctCount = collect($validated['options'])->where('is_correct', true)->count();
        if ($correctCount !== 1) {
            return response()->json([
                'message' => 'Each question must have exactly one correct option.',
            ], 422);
        }

        $question = DB::transaction(function () use ($validated) {
            $q = Question::create([
                'subject_id' => $validated['subject_id'],
                'question_text' => $validated['question_text'],
                'difficulty' => $validated['difficulty'] ?? 'medium',
            ]);

            foreach ($validated['options'] as $opt) {
                $q->options()->create([
                    'text' => $opt['text'] ?? $opt['option_text'],
                    'is_correct' => (bool) $opt['is_correct'],
                ]);
            }

            $q->load('options');
            $q->options->makeVisible('is_correct');

            return $q;
        });

        return response()->json([
            'message' => 'Question created successfully.',
            'data' => $question,
        ], 201);
    }

    // 3. حفظ مجموعة أسئلة مرة واحدة (Bulk Save لأسئلة الـ AI)
    public function bulkStore(Request $request)
    {
        $validated = $request->validate([
            'subject_id' => 'required|exists:subjects,id',
            'questions' => 'required|array|min:1',
            'questions.*.question_text' => 'required|string',
            'questions.*.difficulty' => 'nullable|in:easy,medium,hard',
            'questions.*.options' => 'required|array|min:2',
            'questions.*.options.*.text' => 'required_without:questions.*.options.*.option_text|string',
            'questions.*.options.*.option_text' => 'required_without:questions.*.options.*.text|string',
            'questions.*.options.*.is_correct' => 'required|boolean',
        ]);

        foreach ($validated['questions'] as $index => $qData) {
            $correctCount = collect($qData['options'])->where('is_correct', true)->count();
            if ($correctCount !== 1) {
                $questionNumber = $index + 1;
                return response()->json([
                    'message' => "Question #{$questionNumber} must have exactly one correct option.",
                ], 422);
            }
        }

        $createdQuestions = DB::transaction(function () use ($validated) {
            $saved = [];

            foreach ($validated['questions'] as $qData) {
                $q = Question::create([
                    'subject_id' => $validated['subject_id'],
                    'question_text' => $qData['question_text'],
                    'difficulty' => $qData['difficulty'] ?? 'medium',
                ]);

                foreach ($qData['options'] as $opt) {
                    $q->options()->create([
                        'text' => $opt['text'] ?? $opt['option_text'],
                        'is_correct' => (bool) $opt['is_correct'],
                    ]);
                }

                $q->load('options');
                $q->options->makeVisible('is_correct');
                $saved[] = $q;
            }

            return $saved;
        });

        return response()->json([
            'message' => count($createdQuestions) . ' questions saved to the question bank successfully.',
            'data' => $createdQuestions,
        ], 201);
    }

    // 4. تعديل سؤال واختياراته
    public function update(Request $request, $id)
    {
        $question = Question::findOrFail($id);

        $validated = $request->validate([
            'subject_id' => 'sometimes|exists:subjects,id',
            'question_text' => 'sometimes|required|string',
            'difficulty' => 'sometimes|in:easy,medium,hard',
            'options' => 'sometimes|required|array|min:2',
            'options.*.text' => 'required_without:options.*.option_text|string',
            'options.*.option_text' => 'required_without:options.*.text|string',
            'options.*.is_correct' => 'required_with:options|boolean',
        ]);

        if (isset($validated['options'])) {
            $correctCount = collect($validated['options'])->where('is_correct', true)->count();
            if ($correctCount !== 1) {
                return response()->json([
                    'message' => 'Each question must have exactly one correct option.',
                ], 422);
            }
        }

        $updatedQuestion = DB::transaction(function () use ($question, $validated) {
            $question->update([
                'subject_id' => $validated['subject_id'] ?? $question->subject_id,
                'question_text' => $validated['question_text'] ?? $question->question_text,
                'difficulty' => $validated['difficulty'] ?? $question->difficulty,
            ]);

            if (isset($validated['options'])) {
                $question->options()->delete();

                foreach ($validated['options'] as $opt) {
                    $question->options()->create([
                        'text' => $opt['text'] ?? $opt['option_text'],
                        'is_correct' => (bool) $opt['is_correct'],
                    ]);
                }
            }

            $question->load('options');
            $question->options->makeVisible('is_correct');

            return $question;
        });

        return response()->json([
            'message' => 'Question updated successfully.',
            'data' => $updatedQuestion,
        ], 200);
    }

    // 5. مسح سؤال
    public function destroy($id)
    {
        $question = Question::findOrFail($id);
        $question->delete();

        return response()->json([
            'message' => 'Question deleted successfully.',
        ], 200);
    }
}