<?php

// uesr and profile related all route will go there

Route::group(['middleware' => 'auth'],function(){

Route::get('profile',
	[
	  'as'   => 	'user.profile',
	  'uses' => 	'Front\User\UserController@index',
    ]
);

Route::get('profile/update',
	[
	  'as'   => 	'user.information',
	  'uses' => 	'Front\User\UserController@profileUpdate',
    ]
);
Route::post('profile/update',
	[
	  'as'   => 	'user.information.store',
	  'uses' => 	'Front\User\UserController@Update',
    ]
);

Route::get('profile/order',
	[
		'as'   => 'user.order',
		'uses' => 'Front\User\UserController@order'
    ]
);

Route::get('user-order-list',
	[
		'as'   => 'user-order-list',
		'uses' => 'Front\User\UserController@getUserOrder'
    ]
);

Route::get('profile/change-password',
	[
		'as'   => 'user.change.password',
		'uses' => 'Front\User\UserController@passwordChange'
    ]
);

Route::post('profile/change-password',
	[
		'as'   => 'change.password.post',
		'uses' => 'Front\User\UserController@storeNewPassword'
    ]
);


});

