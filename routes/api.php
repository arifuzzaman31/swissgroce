<?php

use App\Http\Controllers\Api\ApiAssetController;
use App\Http\Controllers\Front\WebController;
use App\Http\Controllers\Offers\CampaignController;
use Illuminate\Support\Facades\Route;

/*
|--------------------------------------------------------------------------
| API Routes
|--------------------------------------------------------------------------
|
| Here is where you can register API routes for your application. These
| routes are loaded by the RouteServiceProvider within a group which
| is assigned the "api" middleware group. Enjoy building your API!
|
 */

// Route::middleware('auth:api')->get('/user', function (Request $request) {
//     return $request->user();
// });

// asset list
Route::get('category-list', [WebController::class, 'CategoryList']);
Route::get('subcategory-by-category/{category_id}', [ApiAssetController::class, 'getSubCategoryByCategory']);
Route::get('subsubcategory-by-subcategory/{sub_category_id}', [ApiAssetController::class, 'getSubSubCategoryBySubCategory']);
Route::get('get-brand/{sub_sub_category_id}', 'Product\SubSubCategoryController@getSubSubCategoryBrand');
Route::get('category/{id}', [ApiAssetController::class, 'categoryDetails']);
Route::get('subcategory/{id}', [ApiAssetController::class, 'subCategoryDetails']);
Route::get('subsubcategory/{id}', [ApiAssetController::class, 'subSubCategoryDetails']);
Route::get('size-list', 'Product\SizeController@sizeList');
Route::get('get-color', 'Product\ColorController@getColor');

// campaign list
Route::get('all-campaign', [CampaignController::class, 'offerList']);
Route::get('home-campaign', 'Front\WebController@homeOffers');
Route::get('hot-deal', 'Front\WebController@hotDeal');
Route::get('on-sale', 'Front\WebController@onSale');
// Route::get('offer/{id}/{name}', 'Offers\CampaignController@getOffer')->name('all-offer.product');

Route::get('related-product/{sub_cat_id}/{id}', 'Front\WebController@relatedDeal');

Route::post('user/subscribe', 'Front\WebController@subscribe');

// Route::get('product/category/{id}/{slug}', 'Front\WebController@categoryProduct')->name('category.product')->where('slug', '.*');

// product details

// category product
Route::get('product/category/{id}/{slug?}', 'Front\WebController@categoryProduct')->name('category.product')->where('slug', '.*');

// sub category product
Route::get('product/sub-category/{id}/{slug?}', 'Front\WebController@subCategory')->name('subcategory.product')->where('slug', '.*');

// sub sub category product
Route::get('product/sub-sub-category/{id}/{slug?}', 'Front\WebController@subSubCategory')->name('subsubcategory.product')->where('slug', '.*');

// product

Route::get('product-list', [WebController::class, 'productList']);
Route::get('product/{id}/{slug}', 'Front\WebController@productDetails')->name('product.details')->where('slug', '.*');

// asset list
