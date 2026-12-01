<?php

use Illuminate\Http\Request;
use Illuminate\Support\Facades\Route;
use App\Http\Controllers\QuestionBankController;

Route::get('/user', function (Request $request) {
    return $request->user();
})->middleware('auth:sanctum');

// Question Bank CRUD & Bulk Save (Zeyad)
Route::get('/subjects/{subjectId}/questions', [QuestionBankController::class, 'indexBySubject']);
Route::post('/questions', [QuestionBankController::class, 'store']);
Route::post('/questions/bulk', [QuestionBankController::class, 'bulkStore']);
Route::put('/questions/{id}', [QuestionBankController::class, 'update']);
Route::delete('/questions/{id}', [QuestionBankController::class, 'destroy']);