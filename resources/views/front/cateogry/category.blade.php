@extends('front.master.master')

@section('content')

   <!-- home category from js  -->
    <category-subcategory :category='@json($category)'></category-subcategory>
   <!-- home category from js  -->

        <!--  end category-->

        <!--  start hot deal -->
         <!-- <hot-deal :currency="{{ $current_currency }}"></hot-deal> -->
        <!--  end   hot deal -->
@endsection

@push('script')
<script src="{{ asset('public/js/front.js') }}"></script>
@endpush