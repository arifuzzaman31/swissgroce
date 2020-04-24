@extends('front.master.master')

@section('title')
 {{ $seo_info->title }}
@endsection

@section('meta')
    <!-- Twitter Card  -->
    <meta name="twitter:card" content="summary">
    <meta name="twitter:title" content="{{ $seo_info->title }}">
    <meta name="twitter:site" content="@shakhawat_fci">
    <meta name="twitter:creator" content="@shakhawat_fci">
    <meta name="twitter:description" content="{!! $seo_info->description !!}">
    <meta name="twitter:image" content="{{ url('images/setting/seo/'.$seo_info->meta_image) }}">

    <!-- Open Graph  -->
    <meta property="og:title" content="{{ $seo_info->title }}" />
    <meta property="og:type" content="Ecommerce Site" />
    <meta property="og:url" content="{{ url('/') }}" />
    <meta property="og:image" content="{{ url('images/setting/seo/'.$seo_info->meta_image) }}" />
    <meta property="og:description" content="{!! $seo_info->description !!}" />

@endsection
@section('content')

   <!-- home category from js  -->
    <home-category></home-category>
   <!-- home category from js  -->

        <!--  end category-->

        <!--start banner-->
        <div class="container">
         <home-offers></home-offers>
        </div>
        <!--end banner-->

        <!--  start hot deal -->
        @php 
            $currency = getCurrentCurrency();
            @endphp 
         <hot-deal :currency="{{ $currency }}"></hot-deal>
        <!--  end   hot deal -->
@endsection

@push('script')
<script src="{{ asset('public/js/front.js') }}"></script>
@endpush