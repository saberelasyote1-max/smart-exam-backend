<?php

namespace App\Http\Controllers;

use App\Models\Subject;
use Illuminate\Http\Request;

class SubjectController extends Controller
{
    // 1. عرض المواد: Admin يشوف كل المواد، والطالب يشوف مواد قسمه وسنته الدراسية فقط
    public function index(Request $request)
    {
        $user = $request->user();

        // لو اليوزر مسجل دخول بالتوكن ناخد بياناته، ولو بنجرب بدون توكن ناخدها من الـ Query Params
        $role = $user ? $user->role : $request->query('role', 'admin');
        $departmentId = $user ? $user->department_id : $request->query('department_id');
        $level = $user ? $user->level : $request->query('level');

        $query = Subject::with('department:id,name,code')
            ->withCount('questions')
            ->latest();

        if ($role === 'student') {
            if (!$departmentId || !$level) {
                return response()->json([
                    'message' => 'Student department_id and level are required to view subjects.',
                ], 422);
            }

            $query->where('department_id', $departmentId)
                  ->where('level', $level);
        } else {
            // لو Admin، يقدر اختيارياً يفلتر بقسم أو سنة دراسية معينة
            if ($request->filled('department_id')) {
                $query->where('department_id', $request->query('department_id'));
            }
            if ($request->filled('level')) {
                $query->where('level', $request->query('level'));
            }
        }

        $subjects = $query->get();

        return response()->json([
            'role_view' => $role,
            'total_subjects' => $subjects->count(),
            'data' => $subjects,
        ], 200);
    }

    // 2. إضافة مادة جديدة تحت قسم وسنة دراسية معينة (وتحديد مدة الامتحان وعدد أسئلته)
    public function store(Request $request)
    {
        $validated = $request->validate([
            'name' => 'required|string|max:255',
            'department_id' => 'required|exists:departments,id',
            'level' => 'required|integer|min:1|max:4',
            'duration_minutes' => 'nullable|integer|min:1|max:300',
            'exam_questions_count' => 'nullable|integer|min:1|max:200',
        ]);

        // منع تكرار نفس اسم المادة في نفس القسم ونفس السنة الدراسية
        $exists = Subject::where('name', $validated['name'])
            ->where('department_id', $validated['department_id'])
            ->where('level', $validated['level'])
            ->exists();

        if ($exists) {
            return response()->json([
                'message' => 'This subject already exists for the selected department and level.',
            ], 422);
        }

        $subject = Subject::create([
            'name' => $validated['name'],
            'department_id' => $validated['department_id'],
            'level' => $validated['level'],
            'duration_minutes' => $validated['duration_minutes'] ?? 30,
            'exam_questions_count' => $validated['exam_questions_count'] ?? 10,
        ]);

        $subject->load('department:id,name,code')->loadCount('questions');

        return response()->json([
            'message' => 'Subject created successfully.',
            'data' => $subject,
        ], 201);
    }

    // 3. عرض تفاصيل مادة واحدة
    public function show($id)
    {
        $subject = Subject::with('department:id,name,code')
            ->withCount('questions')
            ->findOrFail($id);

        return response()->json([
            'data' => $subject,
        ], 200);
    }

    // 4. تعديل إعدادات مادة (اسمها، قسمها، سنتها، مدة الامتحان، أو عدد الأسئلة)
    public function update(Request $request, $id)
    {
        $subject = Subject::withCount('questions')->findOrFail($id);

        $validated = $request->validate([
            'name' => 'sometimes|required|string|max:255',
            'department_id' => 'sometimes|required|exists:departments,id',
            'level' => 'sometimes|required|integer|min:1|max:4',
            'duration_minutes' => 'sometimes|required|integer|min:1|max:300',
            'exam_questions_count' => 'sometimes|required|integer|min:1|max:200',
        ]);

        if (isset($validated['exam_questions_count'])) {
            $availableQuestions = $subject->questions_count;
            if ($validated['exam_questions_count'] > $availableQuestions) {
                return response()->json([
                    'message' => "Cannot set exam questions count ({$validated['exam_questions_count']}) higher than available questions in the question bank ({$availableQuestions}).",
                ], 422);
            }
        }

        $subject->update($validated);
        $subject->load('department:id,name,code')->loadCount('questions');

        return response()->json([
            'message' => 'Subject updated successfully.',
            'data' => $subject,
        ], 200);
    }

    // 5. مسح مادة
    public function destroy($id)
    {
        $subject = Subject::findOrFail($id);
        $subject->delete();

        return response()->json([
            'message' => 'Subject deleted successfully.',
        ], 200);
    }
}