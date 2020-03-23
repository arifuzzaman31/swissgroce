@extends('front.master.master')

@section('content')


        <!--  start category product  -->
         <sub-category-product  :sub_category='@json($sub_category)' :currency="{{ $current_currency }}"></sub-category-product>
        <!--  end   category product -->
@endsection

@push('script')
<script src="{{ asset('public/js/front.js') }}"></script>
@endpush