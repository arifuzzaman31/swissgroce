<?php

namespace App\Http\Controllers\Front\User;

use App\Http\Controllers\Controller;
use Illuminate\Http\Request;
use Auth;
use Hash;
use App\Model\Order\Order;
use App\User;

class UserController extends Controller
{
    /**
     * Display a listing of the resource.
     *
     * @return \Illuminate\Http\Response
     */
    public function index()
    {
        
        return view('front.user.dashboard');
    }

    public function profileUpdate()
    {
        $users = User::find(Auth::id())->first();
        return view('front.user.update_profile',['user' => $users]);
    }

    public function order()
    {
        return view('front.user.orders');
    }

    public function getUserOrder()
    {
        $orders = Order::where('user_id',Auth::id())->paginate(8);
        return $orders;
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
        //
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
    public function update(Request $request)
    {
        $request->validate([
            'username' => 'required|max:100',
            'email' => 'required|email|unique:users,email,'.Auth::id(),
        ]);

        $user = User::find(Auth::id())->first();
        $user->name = $request->username;
        $user->email = $request->email;
        $user->phone = $request->phone;
        $user->address = $request->address;
        $user->update();
        return redirect()->back()->with('success','Profile Updated Successfully!');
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

    public function passwordChange()
    {
        return view('auth.changePassword');
    }

    public function storeNewPassword(Request $request)
    {
        $request->validate([
            'oldpassword' => 'required',
            'password' => 'required|confirmed|min:6'
        ]);

       $hasPassword = Auth::user()->password;

       if(Hash::check($request->oldpassword,$hasPassword)){
          $user = User::find(Auth::id());
          $user->password = Hash::make($request->password);
          $user->save();
          Auth::logout();
          return redirect()->route('login')->with('success','Password is Changed Successfully!');
       } else {
         return redirect()->back()->with('error','Current Password is Invalid!');
       }
    }
}
