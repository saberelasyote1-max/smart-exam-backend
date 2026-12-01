<?php

use Illuminate\Http\Request;
use Illuminate\Support\Facades\Route;
use App\Http\Controllers\AiQuizController;

Route::get('/user', function (Request $request) {
    return $request->user();
})->middleware('auth:sanctum');

// مسار استخراج وحل الأسئلة بالذكاء الاصطناعي (تاسك صادق)
Route::post('/ai/generate-quiz', [AiQuizController::class, 'extractFromImage']);