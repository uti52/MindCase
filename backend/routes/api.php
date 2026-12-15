<?php

use Illuminate\Support\Facades\Route;
use App\Http\Controllers\Api\AuthController;
use App\Http\Controllers\Api\GameResultController;

// API connection test
Route::get('/test', function () {
    return response()->json([
        'success' => true,
        'message' => 'MindCase API is running',
    ]);
});

// Public authentication
Route::middleware('throttle:10,1')->group(function () {
    Route::post('/register', [
        AuthController::class,
        'register'
    ]);

    Route::post('/login', [
        AuthController::class,
        'login'
    ]);
});

// Protected endpoints
Route::middleware('auth:sanctum')->group(function () {

    // User authentication
    Route::get('/profile', [
        AuthController::class,
        'profile'
    ]);

    Route::post('/logout', [
        AuthController::class,
        'logout'
    ]);

    // Investigation results
    Route::get('/game-results', [
        GameResultController::class,
        'index'
    ]);

    Route::post('/game-results', [
        GameResultController::class,
        'store'
    ]);

    Route::get('/game-results/{id}', [
        GameResultController::class,
        'show'
    ]);

    // User statistics
    Route::get('/statistics', [
        GameResultController::class,
        'statistics'
    ]);
});