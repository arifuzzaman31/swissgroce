@extends('front.master.master')

@section('content')
    <!--start banner-->
    <div class="container">
     	<offers-product :campaignid="{{ $campaign }}" :currency="{{ $current_currency }}"></offers-product>
    </div>
    <!--end banner-->
@endsection

@push('script')
<script src="{{ asset('public/js/front.js') }}"></script>
@endpush