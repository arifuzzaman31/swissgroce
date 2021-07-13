<?php

// route for seller

use App\Http\Controllers\SellerController;
use Illuminate\Support\Facades\Route;

Route::post('seller-registraion', [SellerController::class, 'store']);
Route::post('seller-verification', [SellerController::class, 'verify']);
Route::post('seller/login', [SellerController::class, 'login']);
Route::group(['middleware' => 'seller'], function () {
    Route::get('get-seller', function () {
        return response()->json(auth()->guard('seller')->user());

    });
});
