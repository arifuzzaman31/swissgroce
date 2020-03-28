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

        <div class="container mb30 mt30">
            <div class="row">
                <div class="col-lg-12 col-sm-12 ">
                    <div class="breadcrumb clearfix">
                        <div class="col-lg-6 col-sm-6">
                            <div class="float-l">
                                <a href="#"><span>Details</span></a>
                            </div>
                        </div>
                        <div class="col-lg-6 col-sm-6">
                            <div class="float-r">
                                <div class="breadcrumbs">
                                    <a href="#">Home <i class="lni lni-chevron-right"></i></a>
                                    <a href="#">Category <i class="lni lni-chevron-right"></i></a>
                                    <a href="#">Details</a>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
        <!--        end breadcrumbs-->

        <section class="product-details mt30">
            <div class="container">
                <div class="row">
                    <div class="col-lg-6  col-sm-12">
                        <div class="products-slider" style="overflow:hidden;">
                            <div class="big-img">
                                <div class="zoom-left">
                                    <img class="img-fluid" style="" id="product_zoom" src="assets/image/product/13-1.png" data-zoom-image="assets/image/product/13-1.png" />

                                    <div id="product_small" class="mt10">
                                        <a href="#" class="elevatezoom-gallery" data-image="assets/image/product/13-1.png" data-zoom-image="assets/image/product/13-1.png">
                                            <img src="assets/image/product/13-1.png" width="100" class="img-fluid" />
                                        </a>

                                        <a href="#" class="elevatezoom-gallery" data-image="assets/image/product/15-1.png" data-zoom-image="assets/image/product/15-1.png">
                                            <img src="assets/image/product/15-1.png" width="100" class="img-fluid" />
                                        </a>
                                        <a href="#" class="elevatezoom-gallery" data-image="assets/image/product/42.png" data-zoom-image="assets/image/product/42.png">
                                            <img src="assets/image/product/42.png" width="100" class="img-fluid" />
                                        </a>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                    <!-- left product end-->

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
                                <dvi class="num">
                                    <i class="lni lni-chevron-up sub"></i>
                                    <input type="text" id="1" value="0" class="field">
                                    <i class="lni lni-chevron-down add"></i>
                                </dvi>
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
                    <!-- product details end-->
                </div>
            </div>
        </section>

        <section class="details-tab mt50 ">
            <div class="container">
                <div class="row">
                    <div class="navbar navbar-light bg-faded navbar-custom">
                        <div class="nav nav-pills nav-custom" id="myTab">
                            <a class="nav-item nav-link active" href="#des-1" data-toggle="tab">Description</a>
                            <a class="nav-item nav-link" href="#des-2" data-toggle="tab">Description</a>
                            <a class="nav-item nav-link" href="#des-3" data-toggle="tab">Description</a>
                        </div>
                    </div> <!-- Tab panes -->
                    <div class="tab-content custom-content">
                        <div class="tab-pane active" id="des-1">

                            <p>Vivamus in tempor eros. Phasellus rhoncus in nunc sit amet mattis. Integer in ipsum vestibulum, molestie arcu ac, efficitur tellus. Phasellus id vulputate erat.</p>
                            <p>Vivamus in tempor eros. Phasellus rhoncus in nunc sit amet mattis. Integer in ipsum vestibulum, molestie arcu ac, efficitur tellus. Phasellus id vulputate erat.</p>
                            <p>Vivamus in tempor eros. Phasellus rhoncus in nunc sit amet mattis. Integer in ipsum vestibulum, molestie arcu ac, efficitur tellus. Phasellus id vulputate erat.</p>

                        </div>
                        <div class="tab-pane" id="des-2">
                            <p>Vivamus in tempor eros. Phasellus rhoncus in nunc sit amet mattis. Integer in ipsum vestibulum, molestie arcu ac, efficitur tellus. Phasellus id vulputate erat.</p>
                            <p>Vivamus in tempor eros. Phasellus rhoncus in nunc sit amet mattis. Integer in ipsum vestibulum, molestie arcu ac, efficitur tellus. Phasellus id vulputate erat.</p>
                            <p>Vivamus in tempor eros. Phasellus rhoncus in nunc sit amet mattis. Integer in ipsum vestibulum, molestie arcu ac, efficitur tellus. Phasellus id vulputate erat.</p>
                            <p>Vivamus in tempor eros. Phasellus rhoncus in nunc sit amet mattis. Integer in ipsum vestibulum, molestie arcu ac, efficitur tellus. Phasellus id vulputate erat.</p>

                        </div>
                        <div class="tab-pane" id="des-3">
                            <p>Vivamus in tempor eros. Phasellus rhoncus in nunc sit amet mattis. Integer in ipsum vestibulum, molestie arcu ac, efficitur tellus. Phasellus id vulputate erat.</p>
                            <p>Vivamus in tempor eros. Phasellus rhoncus in nunc sit amet mattis. Integer in ipsum vestibulum, molestie arcu ac, efficitur tellus. Phasellus id vulputate erat.</p>
                            <p>Vivamus in tempor eros. Phasellus rhoncus in nunc sit amet mattis. Integer in ipsum vestibulum, molestie arcu ac, efficitur tellus. Phasellus id vulputate erat.</p>
                            <p>Vivamus in tempor eros. Phasellus rhoncus in nunc sit amet mattis. Integer in ipsum vestibulum, molestie arcu ac, efficitur tellus. Phasellus id vulputate erat.</p>
                            <p>Vivamus in tempor eros. Phasellus rhoncus in nunc sit amet mattis. Integer in ipsum vestibulum, molestie arcu ac, efficitur tellus. Phasellus id vulputate erat.</p>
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