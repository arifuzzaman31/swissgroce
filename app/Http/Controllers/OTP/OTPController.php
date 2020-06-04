<?php

namespace App\Http\Controllers\OTP;

use App\Http\Controllers\Controller;
use Illuminate\Http\Request;
use App\Model\OTP;
use App\User;
use App\Sms\AdnSms;
use App\Model\Setting\ShopSetting;
use DB;
class OTPController extends Controller
{
    /**
     * Display a listing of the resource.
     *
     * @return \Illuminate\Http\Response
     */
    public function index()
    {
        //
    }

    /**
     * Show the form for creating a new resource.
     *
     * @return \Illuminate\Http\Response
     */
    public function create()
    {
        //
    }

    /**
     * Store a newly created resource in storage.
     *
     * @param  \Illuminate\Http\Request  $request
     * @return \Illuminate\Http\Response
     */
    public function store(Request $request)
    {
        // store otp code and user
        
        $request->validate([
            'phone' => 'required|size:11',
        ]);

        try
        {
        
        DB::beginTransaction();
        // check if user already in database 

        $user_check = User::where('phone','=',$request->phone)->count();

        // if user not in database then registered him using this phone number 
        if($user_check <= 0)
        {
          $user = new User;
          $user->phone = $request->phone;
          $user->save(); 
        }
        
        //  generating a 4 digit code 
        $random_code = rand(1000,9999);
        
        //  saving code in database  

         $otp = new OTP;
         $otp->phone = $request->phone;
         $otp->code  = $random_code;
         $otp->save();

        //  getting ready the  sms 
        $shop_info = ShopSetting::orderBy('id','desc')->first();
        $shop_name = $shop_info->shop_name;
        $message = "Dear sir please provide this OTP code : $random_code to login in $shop_name";

        // sending sms using adn sms api 
        
        AdnSms::send($request->phone,$message,'TEXT');
        
        DB::commit();

        return redirect()->route('otp.form',['phone'=>$request->phone]);
        
    
    }
    catch(\Exception $e)
    {
    	DB::rollback();
        \Session::flash('error','something went wrong');
        return redirect()->back();
    }



    }

    public function otpForm($phone)
    {
     return view('auth.otp_submit_form',['phone' => $phone]);
    }

    public function otpSubmitByUser(Request $request)
    {

    	$request->validate([
          'code' => 'required',
    	])

    	return $request->all();
    }

    /**
     * Display the specified resource.
     *
     * @param  int  $id
     * @return \Illuminate\Http\Response
     */
    public function show($id)
    {
        //
    }

    /**
     * Show the form for editing the specified resource.
     *
     * @param  int  $id
     * @return \Illuminate\Http\Response
     */
    public function edit($id)
    {
        //
    }

    /**
     * Update the specified resource in storage.
     *
     * @param  \Illuminate\Http\Request  $request
     * @param  int  $id
     * @return \Illuminate\Http\Response
     */
    public function update(Request $request, $id)
    {
        //
    }

    /**
     * Remove the specified resource from storage.
     *
     * @param  int  $id
     * @return \Illuminate\Http\Response
     */
    public function destroy($id)
    {
        //
    }
}
