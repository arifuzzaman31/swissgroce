<?php

// cart related all route will go there 

Route::post('add-to-cart','Cart\CartController@store');
Route::get('cart-items','Cart\CartController@CartItem');
Route::get('cart/remove/{id}','Cart\CartController@destroy');
Route::get('cart/update/{id}/{status}','Cart\CartController@update');