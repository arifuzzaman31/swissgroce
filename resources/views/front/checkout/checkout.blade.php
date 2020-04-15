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
  
</style>

@endpush
@section('content')

<section class="checkout">
    <div class="bg-overlay pt50 pb50">
        <div class="container">
            <form method="POST" action="{{ route('checkout.store') }}" id="#">
                @csrf
            <div class="row">
                <div class="col-lg-6 col-sm-12">
                    <div class="bg-white bg-shadow ">
                        <div class="heading  clearfix p10">
                            <h4 class=" color-black">Shipping Information</h4>
                        </div>

                        @if ($errors->any())
                        holy shiit
                        <div class="alert alert-danger">
                            <ul>
                                @foreach ($errors->all() as $error)
                                <li>{{ $error }}</li>
                                @endforeach
                            </ul>
                        </div>
                        @endif
                        <small class="heading heading-solid center-block heading-width-100 border-light"></small>


                        <div class="clearfix p20">
                            
                                <div class="form-group">
                                    <label for="name">Name <span class="text-danger">*
                                    @if($errors->has('name'))
                                    something 
                                    @endif
                                    </span>
                                    </label>
                                    <input value="{{ Auth::user()->name }}" class="form-control" name="name" placeholder="Name" type="text" id="name">
                                    <p class="ptsan-regular"></p>
                                </div>                                        
                                <div class="form-group">
                                    <label for="name">Phone <span class="text-danger">*</span></label>
                                    <input value="{{ Auth::user()->phone }}" class="form-control" name="phone" placeholder="Phone" type="text" id="name">
                                    <p class="ptsan-regular"></p>
                                </div>

                                <div class="form-group select-box">
                                    <label>Delivery Area</label>
                                    <select class="form-control" name="delivery_area">
                                        <option value="">Select Area</option>
                                        @foreach($shipping_area as $area)
                                        <option value="{{ $area->id }}">{{ $area->city }}</option>
                                        @endforeach
                                    </select>
                                </div>

                               <div class="form-group">
                                    <label for="address">Address <span class="text-danger">*</span></label>
                                    <textarea rows="3" class="form-control" name="address" placeholder="Address" id="address">{{ Auth::user()->address }}</textarea>
                                    <p class="ptsan-regular"></p>
                                </div>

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
                                    <input id="payment-method-cod" class="input-radio" name="payment_method" checked="checked" value="1" type="radio">
                                    <label for="payment-method-cod">Cash on Delivery</label>
<!--                                             <div class="pay-box payment-method-cash ">
                                    <p>Pay with cash upon delivery.</p>
                                </div> -->
                                </div>
                                <!-- cash-->
                                <div class="payment-method">
                                    <input id="payment-method-paypal" class="input-radio" name="payment_method" value="2" type="radio">
                                    <label for="payment-method-paypal"> PayPal <a href="#"></a></label>
                                    <img src="assets/image/payment/paypal-payment-icon.png" alt="">
                                </div>
                                <!-- paypal-->
                                <div class="payment-method">
                                    <input id="payment-method-stripe" class="input-radio" name="payment_method" value="3" type="radio">
                                    <label for="payment-method-stripe"> Stripe <a href="#"></a></label>
                                    <img src="assets/image/payment/stripe-payment-icon.png" alt="">
                                    <div class="pay-box payment-method-cash ">
                                        <input type="text" name="card_no" class="form-control" placeholder="card no">                                        
                                        <input type="text" name="cvvNumber" class="form-control" placeholder="CVC">                                       

                                         <input type="text" name="ccExpiry" class="form-control" placeholder="Expired Month/Year">
                                         <!-- <input type="text" name="ccExpiryYear" class="form-control" placeholder="Expired Year"> -->
                                    </div>
                                </div>
                                <!-- stripe-->                               
                                 <div class="payment-method">
                                    <input id="payment-method-ssl" class="input-radio" name="payment_method" value="4" type="radio">
                                    <label for="payment-method-ssl"> SSL Commerz <a href="#"></a></label>
                                    <img src="assets/image/payment/stripe-payment-icon.png" alt="">
                                </div>
                                <!-- stripe-->

                                <button class="button button-md bg-purple color-white mb20 w-100" type="submit">Place Order</button>
                            </div>
                        </div>
                    </div>
                </div>
                <!--left-->
                <div class="col-lg-6 col-sm-12">
                 <checkout-cart :currency="{{ $current_currency }}"></checkout-cart>
                </div>
                <!--left-->
            </div>
            </form>
        </div>
    </div>
</section>

@endsection

@push('script')
<script src="{{ asset('public/js/front.js') }}"></script>
@endpush