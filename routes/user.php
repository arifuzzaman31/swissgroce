<?php

// uesr and profile related all route will go there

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

Route::get('profile/order',
	[
		'as'   => 'user.order',
		'uses' => 'Front\User\UserController@order'
    ]
);