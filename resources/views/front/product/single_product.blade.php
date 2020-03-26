@extends('front.master.master')
@section('title')
{{ $product->product_name }}
@endsection

@section('meta')
    <!-- Twitter Card  -->
    <meta name="twitter:card" content="product">
    <meta name="twitter:site" content="@my_twitter">
    <meta name="twitter:creator" content="@my_twitter">

    <!-- Open Graph  -->
    <meta property="og:title" content="{{ $product->product_name }}" />
    <meta property="og:type" content="Product" />
    <meta property="og:url" content="{{ route('product.details',['id' => $product->id,'slug' => str_replace(' ', '-', $product->product_name)]) }}" />
    <meta property="og:image" content="{{ url('images/product/feature/'.$product->product_image) }}" />
    <meta property="og:description" content="@if($product->description) {{ $product->description }} @else {{ $seo_info->description }}  @endif" />
    @php 
    $price = $product->selling_price;
    if($product->discount_status == 1 && $product->discount_amount > 0)
     {
       $price = $price - $product->discount_amount;
     }
    @endphp
    <meta property="og:price:amount" content="{{ $price }}" />
    <meta property="og:price:currency" content="{{ $current_currency->code }}"/>
@endsection
@push('style')
        <!--swiper css-->
    <link rel="stylesheet" type="text/css" href="{{ asset('assets/css/swiper.css') }}">
    <!--magnific css-->
    <link rel="stylesheet" type="text/css" href="{{ asset('assets/css/magnific.css') }}">
@endpush
@section('content')
               <section class="product-details mt100">
            <div class="container">
                <div class="breadcrumbs mb30">
                    <a href="#">home <i class='lni lni-chevron-right'></i></a>
                    <a href="#">Category <i class='lni lni-chevron-right'></i></a>
                    <a href="#">Details</a>
                </div>
                <div class="row">
                    <div class="col-lg-6  col-sm-12">
                        <div class="products-slider">
                            <div class="big-img">
                                <div class="swiper-container gallery-top">
                                    <div class="swiper-wrapper ">
                                        <div class="swiper-slide">
                                            <div class="swiper-slide-container">
                                                <a href="{{ asset('assets/image/product/13-1.png') }}"></a><img src="{{ asset('assets/image/product/13-1.png') }}" class="img-fluid" alt="product"></a>
                                            </div>
                                        </div>
                                        <div class="swiper-slide">
                                            <div class="swiper-slide-container">
                                                <img src="{{ asset('assets/image/product/13-1.png') }}" class="img-fluid" alt="product"></div>
                                        </div>
                                        <div class="swiper-slide">
                                            <div class="swiper-slide-container">
                                                <img src="{{ asset('assets/image/product/13-1.png') }}" class="img-fluid" alt="product">
                                            </div>
                                        </div>
                                        <div class="swiper-slide">
                                            <div class="swiper-slide-container">
                                                <img src="{{ asset('assets/image/product/13-1.png') }}" class="img-fluid" alt="product">
                                            </div>
                                        </div>
                                        <div class="swiper-slide">
                                            <div class="swiper-slide-container">
                                                <img src="{{ asset('assets/image/product/13-1.png') }}" class="img-fluid" alt="product">
                                            </div>
                                        </div>
                                    </div>
                                    <!-- Add Arrows -->
                                    <div class="swiper-button-next"></div>
                                    <div class="swiper-button-prev"></div>
                                </div>
                                <div class="swiper-container gallery-thumbs">
                                    <div class="swiper-wrapper">
                                        <div class="swiper-slide">
                                            <div class="swiper-slide-container">
                                                <img width="200" src="{{ asset('assets/image/product/13-1.png') }}" class="img-fluid" alt="product">
                                            </div>
                                        </div>
                                        <div class="swiper-slide">
                                            <div class="swiper-slide-container">
                                                <img width="200" src="{{ asset('assets/image/product/13-1.png') }}" class="img-fluid" alt="product">
                                            </div>
                                        </div>
                                        <div class="swiper-slide">
                                            <div class="swiper-slide-container">
                                                <img width="200" src="{{ asset('assets/image/product/13-1.png') }}" class="img-fluid" alt="product">
                                            </div>
                                        </div>
                                        <div class="swiper-slide">
                                            <div class="swiper-slide-container">
                                                <img width="200" src="{{ asset('assets/image/product/13-1.png') }}" class="img-fluid" alt="product">
                                            </div>
                                        </div>
                                        <div class="swiper-slide">
                                            <div class="swiper-slide-container">
                                                <img width="200" src="{{ asset('assets/image/product/13-1.png') }}" class="img-fluid" alt="product">
                                            </div>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>

                    <div class="col-lg-6  col-sm-12">
                        <div class="pro-det-right">
                            <h3>watch 42mm smartwatch</h3>
                            <div class="price">
                                <span class="price-name">PRICE:</span>
                                <span class="price-number">$225.00</span>
                            </div>
                            <div class="rating">
                                <div class="icon">
                                    <i class='lni lni-star-filled'></i>
                                    <i class='lni lni-star-filled'></i>
                                    <i class='lni lni-star-filled'></i>
                                    <i class='lni lni-star-filled'></i>
                                    <i class='lni lni-star'></i>
                                    <span>128 Reviews</span>
                                </div>
                            </div>
                            <div class="pro-items">
                                <span class="item-name">ITEM NO.: </span>
                                <span class="item-number">127-#5238</span>
                            </div>
                            <div class="pro-avai">
                                <span class="item-name">AVAILABLE: </span>
                                <span class="item-val">YES</span>
                            </div>
                            <div class="short-des">
                                <p>Vivamus in tempor eros. Phasellus rhoncus in nunc sit amet mattis. Integer in ipsum vestibulum, molestie arcu ac, efficitur tellus. Phasellus id vulputate erat.</p>
                            </div>
                            <div class="quantity-select">
                                <span class="minus">QUANTITY:</span>
                                <div class="num">
                                    <i class="lni lni-chevron-up sub"></i>
                                    <input type="text" id="1" value="0" class="field">
                                    <i class="lni lni-chevron-down add"></i>
                                </div>
                            </div>


                            <span class="button-wrapper">
                                <a class="button btn-cart" href="#">
                                    <i class="lni lni-shopping-basket"></i>
                                    Add to Cart
                                </a>
                            </span>
                            <span class="button-wrapper">
                                <a class="button btn-fav" href="#">
                                    <i class='lni lni-heart'></i>
                                    add to favourites
                                </a>
                            </span>
                            <div class="follow ">
                                <span>share:</span>
                                <a class="entry" href="#"><i class='lni lni-facebook-filled'></i></a>
                                <a class="entry" href="#"><i class='lni lni-twitter-filled'></i></a>
                                <a class="entry" href="#"><i class='lni lni-linkedin-original'></i></a>
                                <a class="entry" href="#"><i class='lni lni-pinterest'></i></a>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </section>
   <!-- home category from js  -->
    <!-- <product-details :product='@json($product)'></product-details> -->
   <!-- home category from js  -->

        <!--  end category-->

        <!--  start related product  -->
 
        <!--  end   related product -->
@endsection

@push('script')

<!--swiper js-->
<!-- <script src="{{ asset('assets/js/swiper.js') }}"></script> -->
<!--magnific js-->
<!-- <script src="{{ asset('assets/js/magnific.js') }}"></script> -->

<script src="{{ asset('public/js/front.js') }}"></script>
@endpush