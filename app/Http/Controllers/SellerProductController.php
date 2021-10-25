<?php

namespace App\Http\Controllers;

use App\AllStatic;
use App\Http\Controllers\Controller;
use App\Http\Requests\ProductRequest;
use App\Http\Resources\Product\ProductResource;
use App\Model\Brand;
use App\Model\Category;
use App\Model\Order\OrderDetails;
use App\Model\Product;
use App\Model\ProductColor;
use App\Model\ProductImage;
use App\Model\ProductKeyword;
use App\Model\ProductSize;
use App\Model\Size;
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
            $product->whereBetween('updated_at', [$start, $end]);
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
        $product = $product->paginate(4);

        return ProductResource::collection($product);

    }
}
