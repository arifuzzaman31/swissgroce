@extends('front.master.master')

@section('title')
{{ $shop_info->shop_name }} | Signups
@endsection

@section('meta')
    <!-- Twitter Card  -->
    <meta name="twitter:card" content="summary">
    <meta name="twitter:site" content="@my_twitter">
    <meta name="twitter:creator" content="@my_twitter">

    <!-- Open Graph  -->
    <meta property="og:title" content="{{ $seo_info->title }}" />
    <meta property="og:type" content="Ecommerce Site" />
    <meta property="og:url" content="{{ url('/') }}" />
    <meta property="og:image" content="{{ url('images/setting/seo/'.$seo_info->meta_image) }}" />
    <meta property="og:description" content="{{ $seo_info->description }}" />

@endsection
@section('content')
        <section class="signup-form">
            <div class="bg-overlay pt50 pb50">
                <div class="container">
                    <div class="container">
                        <div class="row">
                            <div class="col-lg-12 col-sm-12">
                                <div class="form bg-white bg-shadow">
                                    <div class="heading text-center clearfix">
                                        <h4 class="pt10 color-dark">Signup</h4>
                                        <small class="heading heading-solid center-block heading-width-100 border-light"></small>
                                    </div>

                                    <div class="p30">
                                        <form method="post" action="{{ route('register') }}" id="#">
                                            @csrf
                                            <div class="form-group ">
                                                <label for="name">Full Name: <span class="text-danger">*</span></label>
                                                <input value="" class="form-control" name="name" placeholder="name" type="text" id="name">
                                                <p class="ptsan-regular"></p>
                                            </div>
                                            <div class="form-group">
                                                <label for="email">Email: <span class="text-danger">*</span></label>
                                                <input value="" class="form-control" name="email" placeholder="Email" type="text" id="email">
                                                <p class="ptsan-regular"></p>
                                            </div>
                                            <div class="form-group col-md-6 grid-no float-l">
                                                <label for="password1">Password: <span class="text-danger">*</span></label>
                                                <input value="" class="form-control " name="Password" placeholder="" type="text" id="password1">
                                                <p class="ptsan-regular"></p>
                                            </div>
                                            <div class="form-group col-md-6 grid-r0 float-l">
                                                <label for="password2">Confirm Password: <span class="text-danger">*</span></label>
                                                <input value="" class="form-control" name="Password" placeholder="" type="text" id="password2">
                                                <p class="ptsan-regular"></p>
                                            </div>
                                            <div class="form-group">
                                                <input type="checkbox" name="starterPrice[]" class="starterPrice " value="" id="signup-agree"><label for="signup-agree">I Agree Terms & Conditions</label>
                                            </div>

                                        </form>
                                        <div class="mt20 clearfix  text-center">
                                            <button class="button button-md bg-dark2 color-white" style="width: 100%">Register</button>
                                            <h5 class="mt20">Already have a account? <strong>
                                                    <a href="{{ route('login') }}" class="te-und-ho">Sign In</a>
                                                </strong></h5>
                                        </div>
                                        <div class="register-social text-center mt20">
                                            <a href="{{ url('login/facebook') }}" class="button button-md  bg-fb color-white mb10"> <i class="fa fa-facebook" aria-hidden="true"></i> Login With Facebook</a>
                                            <a href="{{ url('login/google') }}" class="button button-md  bg-plus color-white ml10 "><i class="fa fa-google-plus" aria-hidden="true"></i> Login With Google</a>
                                        </div>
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
