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
  </ol>
  <div class="carousel-inner">
    <div class="carousel-item active">
      <img class="d-block w-100" src="https://df17fp68uwcso.cloudfront.net/eyJidWNrZXQiOiAibWVkaWEuZXZhbHkuY29tLmJkIiwgImtleSI6ICJtZWRpYS9pbWFnZXMvMjAzYTM3YzEwNjI1LWViYXphci13ZWJzbGllci5wbmciLCAiZWRpdHMiOiB7InJlc2l6ZSI6IHsid2lkdGgiOiAxMzUwLCAiaGVpZ2h0IjogNDYwLCAiZml0IjogImNvbnRhaW4ifSwgImJhY2tncm91bmQiOiB7InIiOiAyNTUsICJnIjogMjU1LCAiYiI6IDI1NSwgImFscGhhIjogMX0sICJmbGF0dGVuIjogdHJ1ZSwgImpwZWciOiB7InF1YWxpdHkiOiA3NX19fQ==" alt="First slide">
    </div>
    <div class="carousel-item">
      <img class="d-block w-100" src="http://limmerz.limmexbd.com/images/campaign/banner/banner_image_5eb6d0233c4df.jpeg" alt="Second slide">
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
@endsection

@push('script')
<script src="{{ asset('public/js/front.js') }}"></script>
@endpush