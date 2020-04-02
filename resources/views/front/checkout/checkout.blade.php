@extends('front.master.master')

@section('title')
 {{ $shop_info->shop_name }} | Checkout
@endsection

@section('meta')
    <!-- Twitter Card  -->
    <meta name="twitter:card" content="summary">
    <meta name="twitter:site" content="@my_twitter">
    <meta name="twitter:creator" content="@my_twitter">

    <!-- Open Graph  -->
    <meta property="og:title" content=" {{ $shop_info->shop_name }} | Checkout" />
    <meta property="og:type" content="Ecommerce Site" />
    <meta property="og:url" content="{{ route('checkout.get') }}" />
    <meta property="og:image" content="{{ url('images/setting/seo/'.$seo_info->meta_image) }}" />
    <meta property="og:description" content="{{ $seo_info->description }}" />

@endsection
@push('style')
<style >
  .cart-icon{
 background-color: rgba(227, 16, 110, 0.1);
border-radius: 50px;
width: 100px;
height: 100px;
color: #fff;
margin: 0 auto;
text-align: center;   
}
.cart-icon i {
    color: #e3106e;
    font-size: 50px;
    line-height: 100px;
}

.shopping-now
{
    color: #e3106e;
}
}  
</style>

@endpush
@section('content')
<!--         <div class="col-md-12 text-center">
         <div class="cart-empty">
           <div class="cart-icon">
               <i class='lni lni-shopping-basket'></i>
           </div>
           <span class="mt10">Your shopping bag is empty.</span>
            <a href="" class="shopping-now">Start shopping now.</a>
       </div>
        </div> -->

           <section class="checkout">
            <div class="bg-overlay pt50 pb50">
                <div class="container">
                    <div class="row">
                        <div class="col-lg-6 col-sm-12">
                            <div class="bg-white bg-shadow ">
                                <div class="heading  clearfix p10">
                                    <h4 class=" color-black">User Information</h4>
                                </div>
                                <small class="heading heading-solid center-block heading-width-100 border-light"></small>


                                <div class="clearfix p20">
                                    <form method="" action="#" id="#">
                                        <div class="form-group">
                                            <label for="name">Name <span class="text-danger">*</span></label>
                                            <input value="" class="form-control" name="name" placeholder="Name" type="text" id="name">
                                            <p class="ptsan-regular"></p>
                                        </div>
                                        <div class="form-group">
                                            <label for="address">Address <span class="text-danger">*</span></label>
                                            <textarea rows="3" class="form-control" name="address" placeholder="Address" id="address"></textarea>
                                            <p class="ptsan-regular"></p>
                                        </div>
                                        <div class="form-group select-box">
                                            <label>Country</label>
                                            <select class="form-control">
                                                <option value="">Select Country</option>
                                                <option value="1">Bangladesh</option>
                                                <option value="2">India</option>
                                                <option value="3">United State</option>
                                            </select>
                                        </div>
                                        <div class="form-group">
                                            <label for="state">State/Country <span class="text-danger">*</span></label>
                                            <input value="" class="form-control" name="state" placeholder="State/Country" type="text" id="state">
                                            <p class="ptsan-regular"></p>
                                        </div>
                                        <div class="form-group">
                                            <label for="code">Zip/Postal Code <span class="text-danger">*</span></label>
                                            <input value="" class="form-control" name="code" placeholder="Zip/Postal Code" type="text" id="code">
                                            <p class="ptsan-regular"></p>
                                        </div>
                                    </form>
                                </div>
                            </div>
                            <!--   end user info-->
                            <div class="form bg-white bg-shadow mt30">
                                <div class="heading  clearfix p10">
                                    <h4 class="color-black">Payment Method</h4>
                                </div>
                                <small class="heading heading-solid center-block heading-width-100 border-light"></small>
                                <div class="p20">
                                    <div class="payment-form ">
                                        <div class="payment-method">
                                            <input id="payment-method-cod" class="input-radio" name="payment-method" checked="checked" value="cod" type="radio">
                                            <label for="payment-method-cod">Cash on Delivery</label>
                                            <div class="pay-box payment-method-cash ">
                                                <p>Pay with cash upon delivery.</p>
                                            </div>
                                        </div>
                                        <!-- cash-->
                                        <div class="payment-method">
                                            <input id="payment-method-paypal" class="input-radio" name="payment-method" value="paypal" type="radio">
                                            <label for="payment-method-paypal"> PayPal <a href="#"></a></label>
                                            <img src="assets/image/payment/paypal-payment-icon.png" alt="">
                                            <div class="pay-box payment-method-paypal" style="display:none;">
                                                <p>Pay via PayPal; you can pay with your credit card if you don’t have a PayPal account.</p>
                                            </div>
                                        </div>
                                        <!-- paypal-->
                                        <div class="payment-method">
                                            <input id="payment-method-stripe" class="input-radio" name="payment-method" value="stripe" type="radio">
                                            <label for="payment-method-stripe"> Stripe <a href="#"></a></label>
                                            <img src="assets/image/payment/stripe-payment-icon.png" alt="">

                                            <div class="pay-box payment_method_stripe" style="display:none;">
                                                <p>Pay via Stripe; you can pay with your credit card if you don’t have a Stripe account.</p>
                                            </div>
                                        </div>
                                        <!-- stripe-->

                                        <button class="button button-md bg-purple color-white mb20 w-100" type="submit">Place Order</button>
                                    </div>
                                </div>
                            </div>
                        </div>
                        <!--left-->
                        <div class="col-lg-6 col-sm-12">
                            <div class="form product-info bg-white bg-shadow">
                                <div class="heading  clearfix p10">
                                    <h4 class="color-black">Cart Summary</h4>
                                </div>
                                <small class="heading heading-solid center-block heading-width-100 border-light"></small>
                                <div class="table-responsive">
                                    <table class="">
                                        <tbody>
                                            <tr>
                                                <td><i class='lni lni-close remove_cart'></i></td>
                                                <td class="quantity-td">
                                                    <div class="quantity">
                                                        <input type="button" value="-" class="minus">
                                                        <input type="text" name="quantity" value="1" title="Qty" class="qty" size="4">
                                                        <input type="button" value="+" class="plus">
                                                    </div>
                                                </td>
                                                <td>
                                                    <img src="assets/image/product/15-1.png" alt="product-image" class="img-fluid">
                                                </td>
                                                <td>
                                                    <span class="title">Fruits and Vegetables Fruits and Vegetables Fruits and Vegetables</span>
                                                    <span class="price">1x$10</span>
                                                </td>
                                                <td><span class="total">$10</span></td>

                                            </tr>
                                            <!-- product item-->
                                            <tr>
                                                <td><i class='lni lni-close remove_cart'></i></td>
                                                <td class="quantity-td">
                                                    <div class="quantity">
                                                        <input type="button" value="-" class="minus">
                                                        <input type="text" name="quantity" value="1" title="Qty" class="qty" size="4">
                                                        <input type="button" value="+" class="plus">
                                                    </div>
                                                </td>
                                                <td>
                                                    <img width="150" src="assets/image/product/15-1.png" alt="product-image" class="img-fluid">
                                                </td>
                                                <td> <span class="title">Fruits and Vegetables</span>
                                                    <span class="price">3x$10</span>
                                                <td><span class="total">$30</span></td>

                                            </tr>
                                            <!-- product item-->
                                            <tr>
                                                <td><i class='lni lni-close remove_cart'></i></td>
                                                <td class="quantity-td">
                                                    <div class="quantity">
                                                        <input type="button" value="-" class="minus">
                                                        <input type="text" name="quantity" value="1" title="Qty" class="qty" size="4">
                                                        <input type="button" value="+" class="plus">
                                                    </div>
                                                </td>
                                                <td>
                                                    <img width="150" src="assets/image/product/15-1.png" alt="product-image" class="img-fluid">
                                                </td>
                                                <td> <span class="title">Fruits and Vegetables</span>
                                                    <span class="price">10x$10</span>
                                                </td>
                                                <td><span class="total">$100</span></td>

                                            </tr>
                                            <!-- product item-->
                                            <tr>
                                                <td colspan="4"><span class="totitle">SubTotal</span></td>
                                                <td><span class="total">$140</span></td>
                                            </tr>
                                            <tr>
                                                <td colspan="4"><span class="totitle"> Delivery Change</span></td>
                                                <td><span class="total">$100</span></td>
                                            </tr>
                                            <tr>
                                                <td colspan="4"><span class="totitle">Total</span></td>
                                                <td><span class="total">$240</span></td>
                                            </tr>
                                        </tbody>
                                    </table>
                                </div>
                            </div>
                        </div>
                        <!--left-->
                    </div>
                </div>
            </div>
        </section>

@endsection

@push('script')
<script src="{{ asset('public/js/front.js') }}"></script>
@endpush