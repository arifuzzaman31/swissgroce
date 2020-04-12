<?php 

// payment related all route 
Route::group(['middleware'=>'auth'],function(){

	Route::get('ssl-commerz/{order_id}',
		[
			'as'   => 'payment.ssl',
			'uses' => 'Payment\PaymentController@sslCommerz'
		]);



});

 // ssl call back 
	Route::post('ssl/success',
		[
			'as'   => 'ssl.success',
			'uses' => 'Payment\PaymentController@sslCommerzSuccess'
		]);

	Route::post('ssl/failed',
		[

			'as'   => 'ssl.failed',
			'uses' => 'Payment\PaymentController@sslCommerzFailed'
		] 
	);

	Route::post('ssl/cancel',
		[

			'as'   => 'ssl.cancel',
			'uses' => 'Payment\PaymentController@sslCommerzCancel'
		] 
	);
