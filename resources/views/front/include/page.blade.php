@extends('front.master.master')

@section('title')
  {{ $data->title }} | {{ $shop_info->shop_name }}
@endsection

@section('meta')
    <!-- Twitter Card  -->
    <meta name="twitter:card" content="summary">
    <meta name="twitter:site" content="@my_twitter">
    <meta name="twitter:creator" content="@my_twitter">

    <!-- Open Graph  -->
    <meta property="og:title" content="{{ $data->title }}" />
    <meta property="og:type" content="Ecommerce Site" />
    <meta property="og:url" content="{{ url('/') }}" />
    <!-- <meta property="og:price:amount" content="$15.00" /> -->
@endsection
@section('content')

        <div class="container">
            <page-info :pagedata="{{ $data }}"></page-info>
        </div>
   
@endsection

@push('script')
<script src="{{ asset('public/js/front.js') }}"></script>
@endpush