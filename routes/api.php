<?php

use App\Http\Controllers\AuthController;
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

    Route::middleware('admin')->group(function () {
        // مسارات الدكتور (Admin) هتتحط هنا بعد الدمج
    });
});