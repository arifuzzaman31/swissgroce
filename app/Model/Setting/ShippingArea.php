<?php

namespace App\Model\Setting;

use Illuminate\Database\Eloquent\Model;

class ShippingArea extends Model
{
    protected $fillable = ['city','status'];

    // relation with order 

    public function order(){
        
        return $this->hasMany('App\Model\Order\Order');
 
    }

    // public function admin()
    // {
    //     return $this->hasMany('App\Model\Admin');
    // }
}
