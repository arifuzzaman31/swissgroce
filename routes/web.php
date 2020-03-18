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
// main page 
// Route::get('/', function () {
//     return view('front.index');
// });

Route::get('/','Front\WebController@index');
Route::get('category-list','Front\WebController@categoryList');
Route::get('home-offers','Front\WebController@homeOffers');
Route::get('hot-deal','Front\WebController@hotDeal');

Route::get('search-product','Front\WebController@searchProduct');

// admin panel 

// Route::group(['prefix'=>'admin','middleware'=>'auth:admin'],function(){
  
 





// });




Auth::routes();

Route::get('/home', 'HomeController@index')->name('home');
