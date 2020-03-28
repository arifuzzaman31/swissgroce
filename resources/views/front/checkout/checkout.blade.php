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

    <div class="container">
              <div class="row category mt50">
                <div class="col-md-12">
                    <div class="title text-center">
                        <h4>Checkout</h4>
                    </div>                  
                </div>

                </div>
               <div class="row">
                <div class="col-md-12 text-center">
                    <div class="table-responsive">
                        <table class="table table-stripe table-condensed table-bordered">
                           <thead>
                               <tr>
                                   <th>Product</th>
                                   <th>Image</th>
                                   <th>Qty</th>
                                   <th>Unit Price</th>
                                   <th>Total</th>
                               </tr>
                           </thead>

                           <tbody>
                               <tr>
                                   <td>Lorem</td>
                                   <td>ispum</td>
                                   <td>                              
                                    <i title="Add one more" @click="updateCart(value.rowId,'increment')" class='lni lni-chevron-up '></i>
                               <input type="text" :id="index" :value="1" class="field" />
                               <i title="Remove one" @click="updateCart(value.rowId,'decrement')" class='lni lni-chevron-down'></i>
                                  </td>
                                   <td>Suit</td>
                                   <td>Imor</td>
                               </tr>
                           </tbody>
                        </table>
                    </div>
                </div>
                <div class="col-md-12 text-center">
                 <div class="cart-empty">
                   <div class="cart-icon">
                       <i class='lni lni-shopping-basket'></i>
                   </div>
                   <span class="mt10">Your shopping bag is empty.</span>
                    <a href="" class="shopping-now">Start shopping now.</a>
               </div>
                </div>
               </div>
            </div>

@endsection

@push('script')
<script src="{{ asset('public/js/front.js') }}"></script>
@endpush