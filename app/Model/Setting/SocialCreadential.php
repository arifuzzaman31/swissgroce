<?php

namespace App\Model\Setting;

use Illuminate\Database\Eloquent\Model;

class SocialCreadential extends Model
{
    // relation with seo setting 

    public function seo_setting(){

    	return $this->belongsTo('App\Model\Setting\SeoSetting');
    }
}
