@extends('front.master.master')

@section('title')
{{ $shop_info->shop_name }} | Signup
@endsection

@section('meta')
    <!-- Twitter Card  -->
    <meta name="twitter:card" content="summary">
    <meta name="twitter:site" content="@my_twitter">
    <meta name="twitter:creator" content="@my_twitter">

    <!-- Open Graph  -->
    <meta property="og:title" content="{{ $seo_info->title }}" />
    <meta property="og:type" content="Ecommerce Site" />
    <meta property="og:url" content="{{ url('register') }}" />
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
                                <h4 class="pt10 color-dark">Change Password</h4>
                                <small class="heading heading-solid center-block heading-width-100 border-light"></small>
                            </div>

                            <div class="p30">
                                <form method="post" action="{{ route('change.password.post') }}">
                                    @csrf
                                    <div class="form-group">
                                        <label for="oldpassword">Old Password: <span class="text-danger">*</span></label>
                                        <input class="form-control @error('oldpassword') is-invalid @enderror" name="oldpassword" type="password" id="oldpassword" required autocomplete="old-password">
                                        @error('oldpassword')
                                            <span class="invalid-feedback" role="alert">
                                                <strong>{{ $message }}</strong>
                                            </span>
                                        @enderror
                                        <p class="ptsan-regular"></p>
                                    </div>
                                    <div class="form-group">
                                        <label for="password">New Password: <span class="text-danger">*</span></label>
                                        <input class="form-control @error('password') is-invalid @enderror" name="password" type="password" id="password" required autocomplete="new-password">
                                        @error('password')
                                            <span class="invalid-feedback" role="alert">
                                                <strong>{{ $message }}</strong>
                                            </span>
                                        @enderror
                                        <p class="ptsan-regular"></p>
                                    </div>
                                    <div class="form-group">
                                        <label for="password2">Confirm Password: <span class="text-danger">*</span></label>
                                        <input id="password-confirm" type="password" class="form-control" name="password_confirmation" required autocomplete="new-password">
                                        <p class="ptsan-regular"></p>
                                    </div>

                                    <button type="submit" class="button button-md bg-dark2 color-white" style="width: 100%">Update</button>
                                </form>
                               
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
