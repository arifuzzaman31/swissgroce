<?php

namespace App\Http\Controllers\Offers;

use App\Http\Controllers\Controller;
use Illuminate\Http\Request;
use App\Model\Coupon\UserCoupon;
use App\Model\Coupon\Coupon;
use App\Model\Setting\ShippingArea;
use App\User;
use DB;

class SendCouponController extends Controller
{
    public function index()
    {
        $coupons = Coupon::select('id','coupon_code','valid_date')->get();
        $users = User::all();
        $locations = ShippingArea::select('id','city')->get();
        return view('admin.offers.coupon.send_coupon',['user' => $users, 'coupon' => $coupons, 'location' => $locations]);
    }

    public function customerCouponList(Request $request)
    {
        $coupon = UserCoupon::orderBy('updated_at','desc');

         if ($request->keyword != '')
         {
             $coupon->where('coupon_code','LIKE','%'.$request->keyword.'%');
             $coupon->orWhere('user_id','LIKE','%'.$request->keyword.'%');
         }
        $coupon = $coupon->paginate(10);

        return $coupon;
    }

    public function getCustomer(Request $request)
    {
        $user_by_location = [];
        $user_by_id = [];

        if(count($request->user) > 0){
           $user_by_id[] = User::orderBy('name','asc')->whereIn('id',$request->user)->get();
       }
       if(count($request->location) > 0){
         $user_by_location[] = User::orderBy('name','asc')->whereIn('location_id',$request->location)->get();
       }
       return response()->json(['user' => $user_by_id, 'location' => $user_by_location]);
   
    }

    public function store(Request $request)
    {
        return $request->all();
    }
}
