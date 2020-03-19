@extends('front.master.master')

@section('content')

   <!-- home category from js  -->
    <!-- <home-category></home-category> -->
   <!-- home category from js  -->

        <!--  end category-->

        <!--start banner-->
        <div class="container">
         	<offers-product></offers-product>
        </div>
        <!--end banner-->

        <!--  start hot deal -->
         <hot-deal :currency="{{ $current_currency }}"></hot-deal>
        <!--  end   hot deal -->
@endsection

@push('script')
<script src="{{ asset('public/js/front.js') }}"></script>
@endpush