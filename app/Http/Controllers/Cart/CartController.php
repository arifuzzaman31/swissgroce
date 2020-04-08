<?php

namespace App\Http\Controllers\Cart;

use App\Http\Controllers\Controller;
use Illuminate\Http\Request;
use Cart;
use App\Model\Setting\ShippingArea;
use App\Model\Setting\ShippingCost;
use App\Model\Product;
use DB;

class CartController extends Controller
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

    public function shippingAmount(){

        $shipping = ShippingCost::find(1);
        return $shipping;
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

    public function CartItem()
    {
       
       $cart_items = Cart::content();
       $cart_total = Cart::subtotal();
       $cart_count = Cart::count();

       return response()->json([
        'cart_items' => $cart_items, 
        'cart_total' => (float)  $cart_total, 
        'cart_count' => $cart_count 
       ]);


    }

    /**
     * Store a newly created resource in storage.
     *
     * @param  \Illuminate\Http\Request  $request
     * @return \Illuminate\Http\Response
     */
    public function store(Request $request)
    {

       try{

        $id           = $request->id;
        $product_name = $request->product_name;
        $qty          = $request->qty;
        $price        = $request->price;
        $current_qty  = $request->current_qty;
        $image        = $request->product_image;
        $qty_unit     = $request->qty_unit;
        $discount      = $request->discount;

        if ($qty_unit != '') 
        {
           $product_name = $product_name.'('.$qty_unit.')'; 
        }

        // checking stock 
        if($qty > $current_qty)
        {
            return response()->json(['status'=>'error','message' => 'Product out of Stock']);

            return 'error';

        }
         $cart =  Cart::content()->where('id',$id)->first();
         // checking if cart have the product alredy 
         if($cart)
         {  

            if($cart->qty+$qty > $current_qty)
            {
            return response()->json(['status'=>'error','message' => 'Product out of Stock']);
            }

         }

         Cart::add(['id' => $id, 'name' => $product_name, 'qty' => $qty, 'price' => $price, 'weight' => 0, 'options' => ['image' => $image,'stock' => $current_qty,'discount' => (float) $discount],'discount' => 0]);

         
         return response()->json(['status' => 'success','message' => 'Product Added To Cart']);
   
     }
     catch(\Exception $e)
     {
      
      return $e;

     }
    }

    public function checkOutPage()
    {
     $shipping_area = ShippingArea::select('id','city')->where('status','=',1)->get();
     return view('front.checkout.checkout',['shipping_area' => $shipping_area]);
    }


    public function checkoutStore(Request $request)
    {
        $request->validate(
        [
          'name'                 => 'required',
          'phone'                => 'required',
          'delivery_area'        => 'required',
          'address'              => 'required',
          'payment_method'       => 'required',
          'cart_total'           => 'required|numeric|gt:0',
        ]);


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
    public function update($id,$status)
    {
        $cart = Cart::get($id);

        if ($status == 'decrement')
        {
            $qty = $cart->qty - 1;

            Cart::update($id,$qty);

            return response()->json(['status' => 'success','message' => 'Item Decreased']);
        }
        else
        {
         
         if($cart->qty + 1 > $cart->options->stock) 
         {
        return response()->json(['status' => 'error','message' =>'out of stock']);
         }
         else
         {
           
           Cart::update($id,$cart->qty+1);
         return response()->json(['status' => 'success','message' => 'Item Increased']);         

         }


        }
        
    }

    /**
     * Remove the specified resource from storage.
     *
     * @param  int  $id
     * @return \Illuminate\Http\Response
     */
    public function destroy($id)
    {
        try{
           
           Cart::remove($id);

           return response()->json(['status'=>'success','message'=>'item removed']);
        }
        catch(\Exception $e)
        {
          return $e;
        }
    }
}
