@extends('front.master.master')

@section('title')
 {{ $shop_info->shop_name }} | Order History
@endsection

@section('meta')
    <!-- Twitter Card  -->
    <meta name="twitter:card" content="summary">
    <meta name="twitter:site" content="@my_twitter">
    <meta name="twitter:creator" content="@my_twitter">

    <!-- Open Graph  -->
    <meta property="og:title" content="{{ $seo_info->title }} | Orders " />
    <meta property="og:type" content="Ecommerce Site" />
    <meta property="og:url" content="{{ url('/') }}" />
    <meta property="og:image" content="{{ url('images/setting/seo/'.$seo_info->meta_image) }}" />
    <meta property="og:description" content="{{ $seo_info->description }}" />

@endsection
@section('content')
<section class="user-profile mt30 mb30">
    <div class="container">
        <div class="row">
            <div class="col-lg-4 col-sm-12">
                @include('front.user.user-menu')
            </div>
            <div class="col-lg-8 col-sm-12">
                <div class="deshboard ">

                    <div class="row">
                        <div class="col-lg-12 col-sm-12 ">
                            <div class="breadcrumb clearfix">
                                <div class="col-lg-6 col-sm-6">
                                    <div class="float-l">
                                        <a href="#"><span>Order History</span></a>
                                    </div>
                                </div>
                                <div class="col-lg-6 col-sm-6">
                                    <div class="float-r">
                                        <div class="breadcrumbs">
                                            <a href="#">Home <i class="lni lni-chevron-right"></i></a>
                                            <a href="#">Order History</a>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                    <div class="row">
                        <div class="col-lg-12 col-sm-12">
                            <div class="user-info bg-white bg-shadow table-responsive ">
                                <table class="table table-hover">
                                    <thead>
                                        <tr>
                                            <th scope="col">Code</th>
                                            <th scope="col">Date</th>
                                            <th scope="col">Amount</th>
                                            <th scope="col">Delivery Status</th>
                                            <th scope="col">Payment Status</th>
                                            <th scope="col"> Options</th>
                                        </tr>
                                    </thead>
                                    <tbody>
                                        <tr>
                                            <th scope="row">#3547687</th>
                                            <td>24-03-2020</td>
                                            <td><i class='lni lni-dollar doller'></i> 500.00</td>
                                            <td>Delivered</td>
                                            <td><i class='lni lni-shield color-green'></i> Paid</td>
                                            <td><a href="#" class="button button-xs bg-dark2 color-white "> Order Details</a></td>
                                        </tr>
                                        <!-- order end-->
                                        <tr>
                                            <th scope="row">#157687</th>
                                            <td>24-03-2020</td>
                                            <td><i class='lni lni-dollar doller'></i> 500.00</td>
                                            <td>Delivered</td>
                                            <td><i class='lni lni-shield color-red'></i> Unpaid</td>
                                            <td><a href="#" class="button button-xs bg-dark2 color-white "> Order Details</a></td>

                                        </tr>
                                        <!-- order end-->

                                        <tr>
                                            <th scope="row">#3547687</th>
                                            <td>24-03-2020</td>
                                            <td><i class='lni lni-dollar doller'></i> 500.00</td>
                                            <td>Delivered</td>
                                            <td><i class='lni lni-shield color-green'></i> Paid</td>
                                            <td><a href="#" class="button button-xs bg-dark2 color-white "> Order Details</a></td>
                                        </tr>
                                        <!-- order end-->
                                        <tr>
                                            <th scope="row">#157687</th>
                                            <td>24-03-2020</td>
                                            <td><i class='lni lni-dollar doller'></i> 500.00</td>
                                            <td>Delivered</td>
                                            <td><i class='lni lni-shield color-red'></i> Unpaid</td>
                                            <td><a href="#" class="button button-xs bg-dark2 color-white "> Order Details</a></td>

                                        </tr>
                                        <!-- order end-->

                                        <tr>
                                            <th scope="row">#3547687</th>
                                            <td>24-03-2020</td>
                                            <td><i class='lni lni-dollar doller'></i> 500.00</td>
                                            <td>Delivered</td>
                                            <td><i class='lni lni-shield color-green'></i> Paid</td>
                                            <td><a href="#" class="button button-xs bg-dark2 color-white "> Order Details</a></td>
                                        </tr>
                                        <!-- order end-->
                                        <tr>
                                            <th scope="row">#157687</th>
                                            <td>24-03-2020</td>
                                            <td><i class='lni lni-dollar doller'></i> 500.00</td>
                                            <td>Delivered</td>
                                            <td><i class='lni lni-shield color-red'></i> Unpaid</td>
                                            <td><a href="#" class="button button-xs bg-dark2 color-white "> Order Details</a></td>

                                        </tr>
                                        <!-- order end-->
                                    </tbody>
                                </table>

                            </div>
                        </div>
                    </div>
                </div>

            </div>
        </div>
    </div>

</section>
@endsection

@push('script')
<script src="{{ asset('public/js/front.js') }}"></script>
@endpush