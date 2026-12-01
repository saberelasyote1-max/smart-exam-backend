<?php

use App\Http\Controllers\AuthController;
use App\Http\Controllers\Api\ExamController;
use App\Http\Controllers\AiQuizController;
use Illuminate\Support\Facades\Route;

// مسارات عامة
Route::prefix('auth')->group(function () {
    Route::post('/register', [AuthController::class, 'register']);
    Route::post('/login', [AuthController::class, 'login']);
});

// مسارات محمية بالتوكن
Route::middleware('auth:sanctum')->group(function () {
    Route::get('/auth/me', [AuthController::class, 'me']);
    Route::post('/auth/logout', [AuthController::class, 'logout']);

    // مسارات الطالب
    Route::prefix('exam')->group(function () {
        Route::get('/subjects', [ExamController::class, 'availableSubjects']);
        Route::get('/start/{subjectId}', [ExamController::class, 'start']);
        Route::post('/submit/{subjectId}', [ExamController::class, 'submit']);
    });

    Route::get('/results/my-results', [ExamController::class, 'myResults']);

    // مسارات الدكتور / الأدمن
    Route::middleware('admin')->group(function () {
        Route::prefix('results')->group(function () {
            Route::get('/all', [ExamController::class, 'allResults']);
            Route::delete('/reset', [ExamController::class, 'resetAttempt']);
        });

        Route::post('/ai/generate-quiz', [AiQuizController::class, 'extractFromImage']);
    });
});