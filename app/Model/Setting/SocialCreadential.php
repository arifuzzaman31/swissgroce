<?php

namespace App\Model\Setting;

use Illuminate\Database\Eloquent\Model;

class SocialCreadential extends Model
{
    // relation with seo setting 
	protected $table = 'social_creadentials';
	
    public function seo_setting(){

    	return $this->belongsTo('App\Model\Setting\SeoSetting');
    }
}
