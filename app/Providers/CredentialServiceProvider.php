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
        $fb = SocialCreadential::where(['provider' =>'facebook','status' =>1])->first();
        $google = SocialCreadential::where(['provider' =>'google','status' =>1])->first();
        $twitter = SocialCreadential::where(['provider' =>'twitter','status' =>1])->first();

        $this->app['config']['services'] = [
            'facebook' => [ 
                'client_id' => $fb ? "$fb->app_id" : 'my_app_id',
                'client_secret' => $fb ? "$fb->app_secret" : 'my_app_secret',
                'redirect' => 'http://localhost/swissgroce/login/facebook/callback'
            ],

            'google' => [ 
                'client_id' => $google ? "$google->app_id" : 'my_app_id',
                'client_secret' => $google ? "$google->app_secret" : 'my_app_secret',
                'redirect' => 'http://localhost/swissgroce/login/google/callback'
            ],

            'twitter' => [ 
                'client_id' => $twitter ? "$twitter->app_id" : 'my_app_id',
                'client_secret' => $twitter ? "$twitter->app_secret" : 'my_app_secret',
                'redirect' => 'http://localhost/swissgroce/login/twitter/callback'
            ],
        ];
    }
}
