<?php

use Illuminate\Support\Facades\Route;
use App\Http\Controllers\api\ApiAuthController; // ✅ Updated path (case-sensitive!)
use App\Http\Controllers\Auth\SignupController;
use App\Http\Controllers\Auth\LoginController;
use App\Http\Controllers\Admin\AdminDashboardController;
use App\Http\Controllers\Admin\ProductController;
use App\Http\Controllers\Auth\ForgotPasswordController;
use App\Http\Controllers\BuyRequestController;
use App\Http\Controllers\CreditSaleRequestController;

// Register route
Route::post('/register', [SignupController::class, 'register']);

// Login route
Route::post('/login', [LoginController::class, 'login']);

Route::post('/forgot-password', [ForgotPasswordController::class, 'forgot']);
Route::post('/reset-password/{token}', [ForgotPasswordController::class, 'reset']);

// Carbon trades endpoints
Route::post('/buy-requests', [BuyRequestController::class, 'store']);
Route::post('/credit-sale-requests', [CreditSaleRequestController::class, 'store']);

?>