@extends('front.master.master')

@section('content')

   <!-- home category from js  -->
    <category-subcategory :category='@json($category)'></category-subcategory>
   <!-- home category from js  -->

        <!--  end category-->

        <!--  start category product  -->
         <category-product :category_id="{{ $category->id }}" :category_name="{{ json_encode($category->category_name) }}" :currency="{{ $current_currency }}"></category-product>
        <!--  end   category product -->
@endsection

@push('script')
<script src="{{ asset('public/js/front.js') }}"></script>
@endpush