
<?php

use Illuminate\Support\Facades\Route;
use App\Http\Controllers\Api\AuthController;

// API PUBLIC
Route::middleware('throttle:10,1')->group(function () {

    Route::post(
        '/register',
        [AuthController::class, 'register']
    );

    Route::post(
        '/login',
        [AuthController::class, 'login']
    );

});

// API PROTECTED
Route::middleware('auth:sanctum')->group(function () {

    Route::get(
        '/profile',
        [AuthController::class, 'profile']
    );

    Route::post(
        '/logout',
        [AuthController::class, 'logout']
    );

});

// TEST CONNECTION
Route::get('/test', function () {
    return response()->json([
        'success' => true,
        'message' => 'MindCase API is running',
    ]);
});
