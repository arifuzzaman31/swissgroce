<?php

// all order related route are here 
Route::group(['prefix'=>'admin','middleware'=>['auth:admin','permission']],function(){

	Route::resource('order','Order\OrderController');
	Route::get('order-list','Order\OrderController@orderList');
	Route::get('order/pdf/{id}','Order\OrderController@pdfLoad');
	Route::get('order/print/{id}','Order\OrderController@printLoad');
	Route::get('order/payment-status/{id}','Order\OrderController@changePaymentStatus');
	Route::get('order/{value}/process-status/{id}','Order\OrderController@changeProcessStatus');
	Route::get('shop/address','Setting\ShopSettingController@getAddress');

});