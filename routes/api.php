<?php

use App\Http\Controllers\Api\AuthController;
use App\Http\Controllers\Api\ExamController;
use Illuminate\Support\Facades\Route;

Route::post('/login', [AuthController::class, 'login']);

Route::middleware('auth:sanctum')->group(function () {

    // مسارات الطالب
    Route::prefix('exam')->group(function () {
        Route::get('/subjects', [ExamController::class, 'availableSubjects']);
        Route::get('/start/{subjectId}', [ExamController::class, 'start']);
        Route::post('/submit/{subjectId}', [ExamController::class, 'submit']);
    });

    Route::get('/results/my-results', [ExamController::class, 'myResults']);

    // مسارات الدكتور / الأدمن
    Route::middleware('admin')->prefix('results')->group(function () {
        Route::get('/all', [ExamController::class, 'allResults']);
        Route::delete('/reset', [ExamController::class, 'resetAttempt']);
    });
});