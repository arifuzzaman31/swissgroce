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
        $coupon = UserCoupon::with('user')->orderBy('updated_at','desc');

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
        // return User::withSum('order')->groupBy('user_id')->get();
        $user_by_location = [];
        $user_by_id = [];
        $user_order = [];

        if(count($request->user) > 0){
           $user_by_id[] = User::with('location')->whereIn('id',$request->user)->get();
        }
        if(count($request->location) > 0){
          $user_by_location[] = User::with('location')->whereIn('location_id',$request->location)->get();
        }

        if($request->order_by == 'most_order' && $request->order_by != ''){
            $last_one_month = date('Y-m-d H:i:s',strtotime("-1 month"));
            $user_order[] = User::with('location')->withCount('order')->where('created_at','>=',$last_one_month)->orderBy('order_count','desc')->get();
        }

        // if($request->order_by == 'most_order_amount' && $request->order_by != ''){
        //     $user_by_id[] = User::withCount('order')->orderBy('order_count','desc')->get();
        // }

       return response()->json(['user' => $user_by_id, 'location' => $user_by_location,'user_by_order' => $user_order]);
   
    }

    public function store(Request $request)
    {
        // return $request->coupon['coupon_code'];
        if(count($request->select_id) > 0){
            foreach($request->select_id as $member)
            {
               $user = new UserCoupon;
               $user->user_id = $member;
               $user->coupon_code = strtoupper(str_replace(' ','',$request->coupon['coupon_code']));
               $user->valid_date  = $request->coupon['valid_date'];
               $user->is_used     = 0;
               $user->is_applied  = 0;
               $user->save();
            }
            return response()->json(['status' => 'success','message' => 'Coupon Set Successfully !']);
        } 
        else {
            return response()->json(['status' => 'error','message' => 'No member Selected !']);
        }
       
    }

    public function destroy($id)
    {
        UserCoupon::find($id)->delete();
        return response()->json(['status' => 'success','message' => 'Coupon Deleted Successfully!']);
    }
}
