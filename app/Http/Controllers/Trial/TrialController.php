<?php

namespace App\Http\Controllers\Trial;

use App\Http\Controllers\Controller;
use Cart;
use Illuminate\Http\Request;

class TrialController extends Controller
{
    /**
     * Display a listing of the resource.
     *
     * @return \Illuminate\Http\Response
     */
    public function index()
    {

        return Cart::instance('trial')->content();

    }

    public function CartItem()
    {

        $cart_items = Cart::instance('trial')->content();
        $cart_total = Cart::instance('trial')->subtotal();
        $cart_count = Cart::instance('trial')->count();

        return response()->json([
            'trial_items' => $cart_items,
            'tiral_total' => (float) $cart_total,
            'trial_count' => $cart_count,
        ]);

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
    public function update(Request $request, $id)
    {

        try
        {
            // check cart item before trial
            if (Cart::count() <= 0) {

                return response()->json(['status' => 'error', 'message' => 'Please add atleast 1 product in cart to get  trial facility']);
            }

            // checking total trial item

            if (Cart::instance('trial')->count() >= 2) {

                return response()->json(['status' => 'error', 'message' => 'Opps! Maximum trial product is 2']);
            }

            $id           = $request->id;
            $product_name = $request->product_name;
            $qty          = $request->qty;
            $price        = $request->price;
            $image        = $request->product_image;
            $size         = $request->size;
            $color        = $request->color;

            $cart = Cart::instance('trial')->content()->where('id', $id)->first();

            if ($cart) {
                return response()->json(['status', 'error', 'message' => 'Already added in trial']);
            }

            Cart::instance('trial')->add([
                'id'      => $id,
                'name'    => $product_name,
                'qty'     => $qty,
                'price'   => $price,
                'weight'  => 0,
                'options' =>
                ['image'   => $image,
                    'stock'    => $current_qty,
                    'size'     => $size ? $size : 'N/A',
                    'color'    => $color ? $color : 'N/A',
                    'discount' => (float) $discount]
                , 'discount' => 0]);

            return response()->json(['status', 'success', 'message' => 'Added To Trial']);

        } catch (\Exception $e) {

            return response()->json(['status', 'error', 'message' => $e->getMessage()]);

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
        try {

            Cart::instance('trial')->remove($id);

            return response()->json(['status' => 'success', 'message' => 'item removed']);
        } catch (\Exception $e) {
            return $e;
        }
    }
}
