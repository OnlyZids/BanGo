<?php

use Illuminate\Http\Request;
use Illuminate\Support\Facades\Route;
use App\Http\Controllers\AuthController;
use App\Http\Controllers\OrderController;
use App\Http\Controllers\MechanicController;
use App\Http\Controllers\ReviewController;

// Rute buat fitur yang bisa diakses tanpa perlu Token (Login & Register)
Route::post('/register', [AuthController::class, 'register']);
Route::post('/login', [AuthController::class, 'login']);

// Rute yang WAJIB pakai Token (buat nanti kalau mau ambil data profil/history)
Route::middleware('auth:sanctum')->group(function () {
    Route::get('/user', function (Request $request) {
        return $request->user();
    });

    // Ini yang dibaca sama Flutter:
    Route::post('/orders', [OrderController::class, 'store']);
    Route::get('/orders', [OrderController::class, 'index']);
    Route::get('/mechanics/find', [MechanicController::class, 'findRandom']);
    Route::post('/reviews', [ReviewController::class, 'store']);
});