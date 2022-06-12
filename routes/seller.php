<?php

// route for seller

use App\Http\Controllers\Product\ProductController;
use App\Http\Controllers\SellerController;
use App\Http\Controllers\SellerProductController;
use Illuminate\Support\Facades\Route;

Route::post('seller-registration', [SellerController::class, 'store']);
Route::post('seller-verification', [SellerController::class, 'verify']);
Route::post('seller/login', [SellerController::class, 'login']);

Route::group(['middleware' => 'seller', 'prefix' => 'seller'], function () {

    Route::get('get-seller', [SellerController::class, 'getSeller']);
    Route::post('product/add', [ProductController::class, 'store']);
    Route::get('product', [SellerProductController::class, 'sellerProductList']);
    Route::get('product/{id}/edit', [ProductController::class,'edit']);
    Route::post('product/{id}/update', [ProductController::class,'update']);
    Route::post('product/{id}/discount', [SellerProductController::class,'discountAdd']);
    Route::delete('product/{id}/destroy', [ProductController::class,'destroy']);
    Route::get('logout', [SellerController::class, 'logout']);
    Route::get('seller-ordered-product', [SellerProductController::class,'sellerOprderProduct'])->name('seller-product');
});

// seller product assets
