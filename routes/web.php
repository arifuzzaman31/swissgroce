<?php


// main page 
// Route::get('/', function () {
//     return view('front.index');
// });

Route::get('/','Front\WebController@index');
Route::get('category-list','Front\WebController@categoryList');
Route::get('home-offers','Front\WebController@homeOffers');
Route::get('hot-deal','Front\WebController@hotDeal');
Route::get('offers','Offers\CampaignController@allOffer');
Route::get('offer/{id}/{name}','Offers\CampaignController@getOffer');

Route::get('search-product','Front\WebController@searchProduct');

// admin panel 

// Route::group(['prefix'=>'admin','middleware'=>'auth:admin'],function(){
  
 





// });




Auth::routes();

Route::get('/home', 'HomeController@index')->name('home');
