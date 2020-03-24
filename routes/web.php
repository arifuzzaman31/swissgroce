<?php

/*
|--------------------------------------------------------------------------
| Web Routes
|--------------------------------------------------------------------------
|
| Here is where you can register web routes for your application. These
| routes are loaded by the RouteServiceProvider within a group which
| contains the "web" middleware group. Now create something great!
|
*/

Route::get('/','Front\WebController@index');
Route::get('category-list','Front\WebController@categoryList');
Route::get('home-offers','Front\WebController@homeOffers');
Route::get('hot-deal','Front\WebController@hotDeal');

// product searching by keyword 
Route::get('search-product','Front\WebController@searchProduct');

// category product 
Route::get('product/category/{id}/{slug?}','Front\WebController@categoryProduct')->name('category.product');

Route::get('category-product-list/{id}','Front\WebController@CategoryProductList');

// sub category product 
Route::get('product/sub-category/{id}/{slug?}','Front\WebController@subCategory')->name('subcategory.product');

Route::get('sub-category-product-list/{id}','Front\WebController@subCategoryProductList');

// product details 

Route::get('product/{id}/{slug}','Front\WebController@productDetails')->name('product.details');


Auth::routes();

Route::get('/home', 'HomeController@index')->name('home');
