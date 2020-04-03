@extends('front.master.master')

@section('title')
 {{ $shop_info->shop_name }} | Profile Update
@endsection

@section('meta')
    <!-- Twitter Card  -->
    <meta name="twitter:card" content="summary">
    <meta name="twitter:site" content="@my_twitter">
    <meta name="twitter:creator" content="@my_twitter">

    <!-- Open Graph  -->
    <meta property="og:title" content="{{ $seo_info->title }} | Profile Update " />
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
                                        <a href="#"><span>User Information</span></a>
                                    </div>
                                </div>
                                <div class="col-lg-6 col-sm-6">
                                    <div class="float-r">
                                        <div class="breadcrumbs">
                                            <a href="#">Home <i class="lni lni-chevron-right"></i></a>
                                            <a href="#">User Information</a>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                    <!--  end breadcrumn-->
                    <div class="row">
                        <div class="col-lg-12 col-sm-12">
                            <div class="user-info bg-white bg-shadow ">
                                <div class="p20">
                                    <form method="POST" action="{{ route('user.information.store') }}" id="user-form">
                                        @csrf
                                        <div class="form-group col-lg-12 col-sm-12">
                                            <label for="user-name" class="">User Name<span class="text-danger"></span></label>
                                            <input id="user-name" class="form-control @error('username') is-invalid @enderror" name="username" value="{{ $user->name }}" type="text">
                                            @error('username')
                                                <span class="invalid-feedback" role="alert">
                                                    <strong>{{ $message }}</strong>
                                                </span>
                                            @enderror
                                        </div>
                                        <div class="form-group col-lg-12 col-sm-12">
                                            <label for="phone-number" class="">Phone Number<span class="text-danger"></span></label>
                                            <input value="{{ $user->phone }}" id="phone-number" class="form-control" name="phone" type="text">
                                        </div>
                                        <div class="form-group col-lg-12 col-sm-12">
                                            <label for="email-address" class="">Email Address<span class="text-danger"></span></label>
                                            <input value="{{ $user->email }}" id="email-address" class="form-control @error('email') is-invalid @enderror" name="email" type="email">
                                            @error('email')
                                                <span class="invalid-feedback" role="alert">
                                                    <strong>{{ $message }}</strong>
                                                </span>
                                            @enderror
                                        </div>
                                        <div class="form-group col-lg-12 col-sm-12">
                                            <label for="address" class="">Address<span class="text-danger"></span></label>
                                            <input value="{{ $user->address }}" id="address" class="form-control" name="address" type="text">
                                        </div>
                                        <div class="form-group col-lg-12 col-sm-12">
                                            <label for="gender" class="customer-form-text "> Gender<span class="text-danger"></span></label>
                                            <div class="check">
                                                <input type="radio" name="gender" value="" id="male"><label for="male">Male</label>
                                                <input type="radio" name="gender" value="" id="female"><label for="female">Female</label>
                                            </div>
                                        </div>
                                        <div class="col-lg-12 col-sm-12">
                                            <button type="submit" class="button button-md bg-dark2 color-white">Profile Update</button>
                                        </div>
                                    </form>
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