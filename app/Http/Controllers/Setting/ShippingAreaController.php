<?php

namespace App\Http\Controllers\Setting;

use App\Http\Controllers\Controller;
use Illuminate\Http\Request;
use App\Model\Setting\ShippingArea;

class ShippingAreaController extends Controller
{
    public function index()
    {
        return view('admin.setting.shipping.shipping_area');
    }

    public function getAreaData(Request $request)
    {
    	$result = new ShippingArea();
    	if($request->status != ''){
    		$result->where('status',$request->status);
    	}

    	 return $result->orderBy('id')->paginate(5);
    	 return $result;
    }

    public function store(Request $request)
    {
    	$request->validate([
    		'name' => 'required|max:100' ]);
    	try {
    		$status = $request->status == true ? 1 : 0;
    		$result = ShippingArea::create([
    			'city' => $request->name,
    			'status' => $status
    		]);
    		return response()->json(['status' => 'success', 'message' => 'New City Added!']);

    	} catch (Exception $e) {

    		return response()->json(['status' => 'error', 'message' => $e->getMessage()]);
    	}
    }

    public function changeStatus($id)
    {
    	$result = ShippingArea::find($id)->first();
    	if($result->status == 0){
    		$result->status = 1;
    		$msg = 'Area is Active!';
    	}else{
    		$result->status = 0;
    		$msg = 'Area is Deactive!';
    	}
    	$result->update();
        return response()->json(['status' => 'success','message' => $msg]);
    }

    public function destroy($id)
    {
    	$result = ShippingArea::find($id)->delete();
    	if($result) {
    		return response()->json(['status' => 'success','message' => 'Area Deleted Successfully!']);
    	}else{
    		return response()->json(['status' => 'error','message' => 'Something is wrong!']);
    	}
    }
}
