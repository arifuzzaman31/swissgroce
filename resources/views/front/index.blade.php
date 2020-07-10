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


   <!-- slider  -->
   <div class="container-fluid">
       <div class="row">
           <div id="carouselExampleIndicators" class="carousel slide" data-ride="carousel">
  <ol class="carousel-indicators">
    <li data-target="#carouselExampleIndicators" data-slide-to="0" class="active"></li>
    <li data-target="#carouselExampleIndicators" data-slide-to="1"></li>
    <li data-target="#carouselExampleIndicators" data-slide-to="2"></li>
    <li data-target="#carouselExampleIndicators" data-slide-to="3"></li>
  </ol>
  <div class="carousel-inner">
    <div class="carousel-item active">
      <a href=""><img class="d-block w-100" src="{{ url('images/slider/3.png') }}" alt="First slide"></a>
    </div>
    <div class="carousel-item">
      <a href=""><img class="d-block w-100" src="{{ url('images/slider/4.png') }}" alt="Second slide"></a>
    </div>    

    <div class="carousel-item">
      <a href=""><img class="d-block w-100" src="{{ url('images/slider/5.png') }}" alt="Second slide"></a>
    </div>    

    <div class="carousel-item">
      <a href=""><img class="d-block w-100" src="{{ url('images/slider/6.png') }}" alt="Second slide"></a>
    </div>
  </div>
  <a class="carousel-control-prev" href="#carouselExampleIndicators" role="button" data-slide="prev">
    <span class="carousel-control-prev-icon" aria-hidden="true"></span>
    <span class="sr-only">Previous</span>
  </a>
  <a class="carousel-control-next" href="#carouselExampleIndicators" role="button" data-slide="next">
    <span class="carousel-control-next-icon" aria-hidden="true"></span>
    <span class="sr-only">Next</span>
  </a>
</div>
       </div>
   </div>
   <!-- slider  -->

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
         <!-- on slae  -->
        <on-sale-product :currency="{{ $currency }}"></on-sale-product>
         <!-- on slae  -->
@endsection

@push('script')
<script src="{{ asset('public/js/front.js') }}"></script>
@endpush