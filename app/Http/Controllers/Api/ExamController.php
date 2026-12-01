<?php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use App\Models\Result;
use App\Models\Subject;
use App\Services\ExamService;
use Exception;
use Illuminate\Http\Request;

class ExamController extends Controller
{
    public function __construct(protected ExamService $examService) {}

    public function availableSubjects(Request $request)
    {
        $student = $request->user();

        $subjects = Subject::where('department_id', $student->department_id)
            ->where('level', $student->level)
            ->get()
            ->map(function ($subject) use ($student) {
                $subject->is_completed = Result::where('student_id', $student->id)
                    ->where('subject_id', $subject->id)
                    ->exists();
                return $subject;
            });

        return response()->json([
            'status' => true,
            'data' => $subjects,
        ]);
    }

    public function start(Request $request, int $subjectId)
    {
        try {
            $examData = $this->examService->startExam($request->user(), $subjectId);

            return response()->json([
                'status' => true,
                'message' => 'تم بدء الامتحان بنجاح',
                'data' => $examData,
            ]);
        } catch (Exception $e) {
            $code = in_array($e->getCode(), [400, 403, 404]) ? $e->getCode() : 400;
            return response()->json([
                'status' => false,
                'message' => $e->getMessage(),
            ], $code);
        }
    }

    public function submit(Request $request, int $subjectId)
    {
        $validated = $request->validate([
            'answers' => 'required|array|min:1',
            'answers.*.question_id' => 'required|integer|exists:questions,id',
            'answers.*.selected_option_id' => 'nullable|integer|exists:options,id',
        ]);

        try {
            $result = $this->examService->submitExam(
                $request->user(),
                $subjectId,
                $validated['answers']
            );

            return response()->json([
                'status' => true,
                'message' => 'تم تسليم الامتحان وتصحيحه بنجاح',
                'data' => [
                    'result_id' => $result->id,
                    'subject' => $result->subject->name,
                    'score' => $result->score,
                    'total_questions' => $result->total_questions,
                    'percentage' => round(($result->score / $result->total_questions) * 100, 2) . '%',
                ],
            ], 201);
        } catch (Exception $e) {
            $code = in_array($e->getCode(), [400, 403, 404]) ? $e->getCode() : 400;
            return response()->json([
                'status' => false,
                'message' => $e->getMessage(),
            ], $code);
        }
    }

    public function myResults(Request $request)
    {
        $results = Result::with('subject:id,name,level')
            ->where('student_id', $request->user()->id)
            ->latest()
            ->get();

        return response()->json([
            'status' => true,
            'data' => $results,
        ]);
    }

    public function allResults(Request $request)
    {
        $query = Result::with([
            'student:id,name,email,department_id,level',
            'subject:id,name,level'
        ])->latest();

        if ($request->has('subject_id')) {
            $query->where('subject_id', $request->subject_id);
        }

        return response()->json([
            'status' => true,
            'data' => $query->get(),
        ]);
    }

    public function resetAttempt(Request $request)
    {
        $validated = $request->validate([
            'student_id' => 'required|integer|exists:users,id',
            'subject_id' => 'required|integer|exists:subjects,id',
        ]);

        $deleted = Result::where('student_id', $validated['student_id'])
            ->where('subject_id', $validated['subject_id'])
            ->delete();

        if (!$deleted) {
            return response()->json([
                'status' => false,
                'message' => 'لا توجد محاولة مسجلة لهذا الطالب في هذه المادة.',
            ], 404);
        }

        return response()->json([
            'status' => true,
            'message' => 'تم إلغاء المحاولة بنجاح، ويمكن للطالب دخول الامتحان مرة أخرى.',
        ]);
    }
}