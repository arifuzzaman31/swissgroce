<?php

namespace App\Http\Controllers\Front;

use App\Http\Controllers\Controller;
use Illuminate\Http\Request;
use App\AllStatic;
use App\Model\Category;
use App\Model\Product;
use App\Model\Campaign;
use App\Http\Resources\Product\CategoryResource;
use App\Http\Resources\Product\ProductResource;
use App\Http\Resources\Offer\CampaignResource;
// use Cart;
use App\Cart\Cart;


class WebController extends Controller
{
    /**
     * Display a listing of the resource.
     *
     * @return \Illuminate\Http\Response
     */
    public function index()
    {
        // \Session::forget('shopping_cart');
         // Cart::add(rand(1,1000),'demo_product',rand(1,15),2,'1kg',rand(20,30),uniqid().'.jpeg');

         // $cart =   Cart::content();
             
         //     dd($cart);
         return view('front.index');
    }

    public function categoryList()
    {

        $category = Category::where('status','=',AllStatic::$active)->get();

        return CategoryResource::collection($category);

    }

    public function homeOffers()
    {
      
       $campaign = Campaign::orderBy('updated_at','desc')
                   ->where('status','=',1)
                   ->take(3)
                   ->get();

       return CampaignResource::collection($campaign);

    }

    public function hotDeal()
    {
        $product = Product::where('status','=',AllStatic::$active)
                          ->where('hot_deal','=',AllStatic::$active)
                          ->get();

        return ProductResource::collection($product);                  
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
