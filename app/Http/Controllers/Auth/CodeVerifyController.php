<?php

namespace App\Http\Controllers\Auth;

use App\Http\Controllers\Controller;
use Illuminate\Http\Request;

class CodeVerifyController extends Controller
{
    //

    public function enterCode()
    {
        // return url('/');
        return view('front.setting.verify');
    }

    public function verifyCode(Request $request)
    {

    }
}
