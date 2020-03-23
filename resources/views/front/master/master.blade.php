<!DOCTYPE html>
<html lang="en-us">

<head>
  @include('front.include.header_asset')

  @stack('style')
</head>

<body id="app_body" onload="loaded()">
  <div id="front-wrapper">
    <header class="header" style="background: #E3106E;">
        <div class="container-fluid">
            <div class="row">
                <div class="col col-lg-1 col-sm-1">
                    <div class="left-menu-toggle">
                        <a id="sidebarCollapse" href="#" class="toggle-nav btn-nav nav-toggle-btn">
                            <i class="lni-menu"></i>
                        </a>
                    </div>
                </div>
                <div class="col col-lg-2 col-sm-2 ">
                    <div class="logo">
                        <a href="{{ url('/') }}"><img src="{{ url('images/logo/'.$shop_info->logo_header) }}" alt="logo" class="img-fluid"></a>
                    </div>
                </div>
                <div class="col-lg-6 col-sm-6">
                  <search-box></search-box>
                </div>
                <div class="col-lg-2 col-sm-2 text-center">
                    <div class="language">
                        <a class="#">EN</a> <span>|</span> <a class="#">BN</a>
                    </div>
                </div>
            </div>
        </div>


    @include('front.include.cart')

    </header>
    <!--    end header-->
  <div class="wrapper">
    <!-- start Sidebar  -->
     
     @include('front.include.left_sidebar')

    <!-- end Sidebar  -->

    <!-- Page Content  -->
    <div id="content">
  <!-- search result apear  -->
    <search-product :currency="{{ $current_currency }}"></search-product>
   <!-- search result apear  -->
        @yield('content')

        <!--start email subscribe-->
        <section class="subscribe clearfix mt50 text-center">
            <div class="container">
                <div class="row">
                    <div class="col-lg-6 col-sm-12">
                        <div class="content">
                            <h2>Get Or Offer</h2>
                        </div>
                    </div>
                    <div class="col-lg-6 col-sm-12">
                        <div class="search">
                            <form>
                                <div class="subs-box">
                                    <input name="subscribe" class=" form-control" placeholder="Your Email Here" value="" type="text">
                                    <button type="submit" class="button src-btn">Subscribe </button>
                                </div>
                            </form>
                        </div>
                    </div>
                </div>
            </div>
        </section>
        <!--end email subscribe-->

        @include('front.include.footer')
</div>
</div>
<!-- Back To Top Button -->
<div id="back-top">
    <a href="#pageWrapper" class="scroll" data-scroll>
        <i class="fa lni-chevron-up"></i>
    </a>
</div>
</div>
<!-- End Back To Top Button -->
    <script>
        var base_url = "{{ url('/') }}"+'/';
    </script>
<!--jquery js-->
<script src="{{ asset('assets/js/jquery-3.2.1.min.js') }}"></script>
<!--boostrap js-->
<script src="{{ asset('assets/js/bootstrap.min.js') }}"></script>
<!--popper js-->
<script src="{{ asset('assets/js/popper.js') }}"></script>
<!--swiper js-->
<script src="{{ asset('assets/js/swiper.js') }}"></script>
<!--magnific js-->
<script src="{{ asset('assets/js/magnific.js') }}"></script>
<!--main js-->
<script src="{{ asset('assets/js/main.js') }}"></script>


@stack('script')


<script type="text/javascript">
       function loaded(){
      $('.sub_category_active').parents('ul').removeAttr("style").hide();
   }
    </script>


</body>

</html>
