<?php

// uesr and profile related all route will go there

Route::group(['middleware' => 'auth'],function(){

Route::get('profile',
	[
	  'as'   => 	'user.profile',
	  'uses' => 	'Front\User\UserController@index',
    ]
);

Route::get('user-dashboard-data','Front\User\UserController@dashboardData');

Route::get('profile/update',
	[
	  'as'   => 	'user.information',
	  'uses' => 	'Front\User\UserController@profileUpdate',
    ]
);

Route::get('profile/order',
	[
		'as'   => 'user.order',
		'uses' => 'Front\User\UserController@order'
    ]
);

Route::get('profile/change-password',
	[
		'as'   => 'user.change.password',
		'uses' => 'Front\User\UserController@passwordChange'
    ]
);


Route::get('authenticate-user','Front\User\UserController@authenticateUser');
Route::post('update-profile','Front\User\UserController@storeUpdateProfile');


});

