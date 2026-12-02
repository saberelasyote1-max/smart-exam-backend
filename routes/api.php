<?php

use App\Http\Controllers\AiQuizController;
use App\Http\Controllers\Api\ExamController;
use App\Http\Controllers\AuthController;
use App\Http\Controllers\DepartmentController;
use App\Http\Controllers\QuestionBankController;
use App\Http\Controllers\SubjectController;
use Illuminate\Support\Facades\Route;

/*
|--------------------------------------------------------------------------
| Public Routes (بدون تسجيل دخول)
|--------------------------------------------------------------------------
*/
Route::prefix('auth')->group(function () {
    Route::post('/register', [AuthController::class, 'register']);
    Route::post('/login', [AuthController::class, 'login']);
});

// عرض الأقسام متاح للكل (عشان الطالب يختار قسمه أثناء التسجيل)
Route::get('/departments', [DepartmentController::class, 'index']);

/*
|--------------------------------------------------------------------------
| Protected Routes (محمية بالتوكن - auth:sanctum)
|--------------------------------------------------------------------------
*/
Route::middleware('auth:sanctum')->group(function () {

    // بيانات المستخدم وتسجيل الخروج (Saif)
    Route::get('/auth/me', [AuthController::class, 'me']);
    Route::post('/auth/logout', [AuthController::class, 'logout']);

    // عرض المواد: Admin يشوف الكل، والطالب يشوف مواد قسمه وسنته بس (Hassan)
    Route::get('/subjects', [SubjectController::class, 'index']);
    Route::get('/subjects/{id}', [SubjectController::class, 'show']);

    // مسارات الامتحان والنتائج للطالب (Saber)
    Route::prefix('exam')->group(function () {
        Route::get('/subjects', [ExamController::class, 'availableSubjects']);
        Route::get('/start/{subjectId}', [ExamController::class, 'start']);
        Route::post('/submit/{subjectId}', [ExamController::class, 'submit']);
    });
    Route::get('/results/my-results', [ExamController::class, 'myResults']);

    /*
    |----------------------------------------------------------------------
    | Admin / Doctor Only Routes (محمية بـ admin middleware)
    |----------------------------------------------------------------------
    */
    Route::middleware('admin')->group(function () {

        // 1. إدارة الأقسام والمواد (Hassan)
        Route::post('/departments', [DepartmentController::class, 'store']);
        Route::put('/departments/{id}', [DepartmentController::class, 'update']);
        Route::delete('/departments/{id}', [DepartmentController::class, 'destroy']);

        Route::post('/subjects', [SubjectController::class, 'store']);
        Route::put('/subjects/{id}', [SubjectController::class, 'update']);
        Route::delete('/subjects/{id}', [SubjectController::class, 'destroy']);

        // 2. استخراج الأسئلة بالذكاء الاصطناعي من الصور (Sadek)
        Route::post('/ai/generate-quiz', [AiQuizController::class, 'extractFromImage']);

        // 3. إدارة بنك الأسئلة (Zeyad)
        Route::get('/subjects/{subjectId}/questions', [QuestionBankController::class, 'indexBySubject']);
        Route::post('/questions', [QuestionBankController::class, 'store']);
        Route::post('/questions/bulk', [QuestionBankController::class, 'bulkStore']);
        Route::put('/questions/{id}', [QuestionBankController::class, 'update']);
        Route::delete('/questions/{id}', [QuestionBankController::class, 'destroy']);

        // 4. متابعة نتائج الطلاب وإعادة المحاولة (Saber)
        Route::prefix('results')->group(function () {
            Route::get('/all', [ExamController::class, 'allResults']);
            Route::delete('/reset', [ExamController::class, 'resetAttempt']);
        });
    });
});

// Temporary route to import local SQL dump once, then remove immediately
Route::get('/import-db-once', function () {
    try {
        $path = storage_path('app/smart_exam_db.sql');
        if (!file_exists($path)) {
            return response()->json(['error' => 'SQL file not found'], 404);
        }

        \Illuminate\Support\Facades\DB::unprepared(file_get_contents($path));

        return response()->json(['status' => 'Imported successfully']);
    } catch (\Throwable $e) {
        return response()->json([
            'error' => $e->getMessage()
        ], 500);
    }
});