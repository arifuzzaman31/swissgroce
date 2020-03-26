@extends('front.master.master')

@section('content')

    <!--start banner-->
    <div class="container">
     	<all-offers></all-offers>
    </div>
    <!--end banner-->
@endsection

@push('script')
<script src="{{ asset('public/js/front.js') }}"></script>
@endpush