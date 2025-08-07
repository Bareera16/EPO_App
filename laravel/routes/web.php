<?php

use Illuminate\Support\Facades\Route;
use App\Http\Controllers\Auth\SignupController;
use App\Http\Controllers\Auth\LoginController;
use App\Http\Controllers\Admin\AdminDashboardController;
use App\Http\Controllers\Admin\ProductController as AdminProductController;
use App\Http\Controllers\Admin\UserController;
use App\Http\Controllers\Admin\OrderController;
use App\Http\Controllers\Admin\ReviewController;
use App\Http\Controllers\Admin\CarbonCreditController;
use App\Http\Controllers\Public\ProductController as PublicProductController; // ✅ correct alias
use App\Http\Controllers\CartController;
use App\Http\Controllers\CheckoutController;
use App\Http\Controllers\CarbonActivityController;
use App\Http\Controllers\User\ProfileController;

Route::middleware(['auth'])->group(function () {
    Route::get('/profile', [ProfileController::class, 'show'])->name('user.profile');
    Route::get('/profile/edit', [ProfileController::class, 'edit'])->name('user.profile.edit');
    Route::post('/profile/update', [ProfileController::class, 'update'])->name('user.profile.update');
});

Route::get('/carbon/create', [CarbonActivityController::class, 'create'])->name('carbon.create');
Route::post('/carbon/store', [CarbonActivityController::class, 'store'])->name('carbon.store');
Route::get('/carbon', [CarbonActivityController::class, 'index'])->name('carbon.index');

/*
|--------------------------------------------------------------------------
| Public Routes
|--------------------------------------------------------------------------
*/

// Welcome Page
Route::get('/', function () {
    return view('welcome');
})->name('welcome.view');


// Homepage (loads welcome page with some products)
Route::get('/', [PublicProductController::class, 'index'])->name('welcome.view');

// Signup Routes
Route::get('/signup', [SignupController::class, 'showForm'])->name('signup.form');
Route::post('/signup', [SignupController::class, 'register'])->name('signup.register');

// Login Routes
Route::get('/login', [LoginController::class, 'showLoginForm'])->name('login.form');
Route::post('/login', [LoginController::class, 'login'])->name('login.submit');
Route::post('/logout', [LoginController::class, 'logout'])->name('logout');

// User-Side Product Listing (Public)
Route::get('/products', [PublicProductController::class, 'all'])->name('products');
Route::get('/cart', [CartController::class, 'view'])->name('cart.index');
Route::post('/cart/add/{id}', [CartController::class, 'add'])->name('cart.store');
Route::get('/cart/remove/{id}', [CartController::class, 'remove'])->name('cart.remove');
Route::get('/cart/decrement/{id}', [CartController::class, 'decrement'])->name('cart.decrement');
Route::get('/cart/clear', [CartController::class, 'clear'])->name('cart.clear');
Route::get('/cart', [CartController::class, 'view'])->name('cart.view');
Route::get('/checkout', [CheckoutController::class, 'showCheckout'])->name('checkout');
Route::post('/confirm-order', [CheckoutController::class, 'confirmOrder'])->name('confirm.order');
Route::get('/order-success', fn() => view('order.success'))->name('order.success');




Route::get('/clear-cart', function () {
    session()->forget('cart');
    return redirect()->back()->with('success', 'Cart session cleared!');
});
/*
|--------------------------------------------------------------------------
| Admin Routes
|--------------------------------------------------------------------------
*/

Route::middleware(['auth', 'admin'])->prefix('admin')->name('admin.')->group(function () {
    Route::get('/dashboard', [AdminDashboardController::class, 'index'])->name('dashboard');
     Route::resource('users', \App\Http\Controllers\Admin\UserController::class);
    
    // Admin Resource Controllers
    Route::resource('products', AdminProductController::class);
    Route::resource('users', UserController::class);
    Route::resource('orders', OrderController::class);
    Route::resource('reviews', ReviewController::class);
    Route::resource('carbon-credits', CarbonCreditController::class);
    Route::get('/admin/orders', [App\Http\Controllers\Admin\OrderController::class, 'index'])->name('admin.orders');
    Route::delete('/admin/orders/{id}', [App\Http\Controllers\Admin\OrderController::class, 'destroy'])->name('admin.orders.destroy');

    

});
