<?php

namespace App\Providers;

use Illuminate\Support\ServiceProvider;
use App\Model\Setting\SocialCreadential;

class CredentialServiceProvider extends ServiceProvider
{
    /**
     * Register services.
     *
     * @return void
     */
    public function register()
    {
        //
    }

    /**
     * Bootstrap services.
     *
     * @return void
     */
    public function boot()
    {
        $data = new SocialCreadential;
        $fb = $data->where(['provider' =>'facebook','status' =>1])->first();
        $google = $data->where(['provider' =>'google','status' =>1])->first();
        $twitter = $data->where(['provider' =>'twitter','status' =>1])->first();
        
        $this->app['config']['services'] = [
            'facebook' => [ 
                'client_id' => "$fb->app_id",
                'client_secret' => "$fb->app_secret",
                'redirect' => 'http://localhost/swissgroce/login/facebook/callback'
            ],

            'google' => [ 
                'client_id' => "$google->app_id",
                'client_secret' => "$google->app_secret",
                'redirect' => 'http://localhost/swissgroce/login/google/callback'
            ],

            'twitter' => [ 
                'client_id' => "$twitter->app_id",
                'client_secret' => "$twitter->app_secret",
                'redirect' => 'http://localhost/swissgroce/login/twitter/callback'
            ],
        ];
    }
}
