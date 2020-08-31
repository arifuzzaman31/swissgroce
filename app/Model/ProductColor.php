<?php

namespace App\Model;

use Illuminate\Database\Eloquent\Model;

class ProductColor extends Model
{
    protected $table = 'product_color';
    
    public function product()
    {
    	return $this->belongsTo('App\Model\Product');
    }
}
