<?php

use Illuminate\Support\Facades\Route;
use App\Http\Controllers\api\ApiAuthController; // ✅ Updated path (case-sensitive!)
use App\Http\Controllers\Auth\SignupController;
use App\Http\Controllers\Auth\LoginController;
use App\Http\Controllers\Admin\AdminDashboardController;
use App\Http\Controllers\Admin\ProductController;

// Register route
Route::post('/register', [SignupController::class, 'register']);

// Login route
Route::post('/login', [LoginController::class, 'login']);


use App\Http\Controllers\Auth\ForgotPasswordController;

Route::post('/forgot-password', [ForgotPasswordController::class, 'forgot']);
Route::post('/reset-password/{token}', [ForgotPasswordController::class, 'reset']);

?>