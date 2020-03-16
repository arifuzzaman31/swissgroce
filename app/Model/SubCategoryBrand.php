<?php

namespace App\Model;

use Illuminate\Database\Eloquent\Model;

class SubCategoryBrand extends Model
{
    // relation with brand 

    public function brand(){

    	return $this->belongsTo('App\Model\Brand')
    	->withDefault(
         [
         	'id' => 0,
         	'brand_name' => 'unknown',
         ]
    	);
    }

    // relation with subcategory 


    public function sub_category(){

    	return $this->belongsTo('App\Model\SubCategory')->withDefault([
          'id' => 0,
          'sub_category_name' => 'unknown',
          'sub_category_native_name' => 'unknown',
    	]);
    }
}
