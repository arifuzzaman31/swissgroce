<?php

namespace App\Http\Controllers;

use App\AllStatic;
use App\Http\Controllers\Controller;
use App\Http\Requests\ProductRequest;
use App\Http\Resources\Product\ProductResource;
use App\Http\Resources\SellerOrderDetailsResource;
use App\Model\Brand;
use App\Model\Category;
use App\Model\Order\OrderDetails;
use App\Model\Product;
use App\Model\ProductColor;
use App\Model\ProductImage;
use App\Model\ProductKeyword;
use App\Model\ProductSize;
use App\Model\Size;
use App\Model\Order\Order;
use App\Model\SubCategory;
use App\Model\SubCategoryBrand;
use App\Model\SubSubCategory;
use Auth;
use DB;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Storage;
use Image;

class SellerProductController extends Controller
{
    public function sellerProductList(Request $request)
    {
        
        $search_keyword = $request->keyword;
        $product        = Product::with([
            'category:id,category_name,category_native_name',
            'sub_category:id,sub_category_name,sub_category_native_name',
            'sub_sub_category:id,sub_sub_category_name,sub_sub_category_native_name',
            'brand:id,brand_name,brand_native_name',
            'multiple_image:id,product_id,image_name','color'
        ])
            ->orderBy('updated_at', 'desc');

        if (Auth::guard('seller')->check()) {
            $product->where('seller_id', '=', Auth::guard('seller')->id());
        }
        if ($request->category != 'undefined' && $request->category != '') {
            $product->where('category_id', '=', $request->category);
        }
        if ($request->sub_category != 'undefined' && $request->sub_category != '') {
            $product->where('sub_category_id', '=', $request->sub_category);
        }

        if ($request->sub_sub_category != 'undefined' && $request->sub_sub_category != '') {
            $product->where('sub_sub_category_id', '=', $request->sub_sub_category);
        }

        if ($request->brand != 'undefined' && $request->brand != '') {
            $product->where('brand_id', '=', $request->brand);
        }

        if ($request->range != '') {
            $date  = $request->range;
            $data  = explode(",", $date);
            $start = date_convert($data[0]);
            $end   = date_convert($data[1]);
            $product->whereBetween('updated_at', [$start,$end]);
        }

        if ($search_keyword != '') {
            // this three field  or combination doing a and comibination with all other combination in upper
            $product->where(function ($query) use ($search_keyword) {
                $query->where('product_name', 'LIKE', '%' . $search_keyword . '%')
                    ->orWhere('product_native_name', 'LIKE', '%' . $search_keyword . '%')
                    ->orWhere('product_keyword', 'LIKE', '%' . $search_keyword . '%');
            });
        }
        // $product = $product->get();
        $product = $product->paginate(12);

        return ProductResource::collection($product);

    }

    public function discountAdd(Request $request,$id)
    {
        try {
            $product = Product::find($id);
            $product->discount_type = $request->discount_type;
            $product->discount_status = $request->discount_status;
            $product->discount = $request->discount;
            $product->discount_amount = $request->discount_amount;
            $product->update();
            
            return response()->json(['status' => 'success', 'message' => 'Discount Added!']);

        } catch (\Exception $e) {
            return response()->json(['status' => 'error', 'message' => 'oops! something went wrong']);
        }
    }

    public function sellerOprderProduct(Request $request)
    {
        $details = OrderDetails::with('order','product','brand','category')
                ->where('seller_id', Auth::guard('seller')->id());
            $keyword = $request->keyword;
            if ($keyword != '' && $keyword != 'undefined') {
                // this three field  or combination doing a and comibination with all other combination in upper
                $details = $details->whereHas('product',function($query) use($keyword){
                    $query->where('product_name', 'LIKE', '%' . $keyword . '%')
                        ->orWhere('product_native_name', 'LIKE', '%' . $keyword . '%')
                        ->orWhere('product_keyword', 'LIKE', '%' . $keyword . '%');
                });

                $details = $details->whereHas('category',function($query) use($keyword){
                    $query->where('category_name', 'LIKE', '%' . $keyword . '%')
                        ->orWhere('category_native_name', 'LIKE', '%' . $keyword . '%');
                });

                $details = $details->whereHas('brand',function($query) use($keyword){
                    $query->where('brand_name', 'LIKE', '%' . $keyword . '%')
                        ->orWhere('brand_native_name', 'LIKE', '%' . $keyword . '%');
                });

                $details = $details->whereHas('order',function($query) use($keyword){
                    $query->where('order_date', 'LIKE', '%'. $keyword .'%');
                });

                $details = $details->orWhere('selling_price', 'LIKE', '%' . $keyword . '%');
            }

            if($request->date_range != '' && $request->date_range != 'undefined'){
                $data = json_encode($request->date_range,true);
                return $data[0];
                $details = $details->orWhere('selling_price', 'LIKE', '%' . $keyword . '%');
                $start = date_convert($data[0]);
                $end   = date_convert($data[1]);
                $details = $details->whereBetween('created_at', [$start,$end]);
            }
                // ->get();
        $details = $details->paginate(10);
        return SellerOrderDetailsResource::collection($details);
    }
}
