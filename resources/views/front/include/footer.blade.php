<footer>
<div class="container">
    <div class="row footer-primary clearfix   mb20 ">
                <div class="col-lg-3 col-sm-6 xs-mb30">
                    <div class="logo">
                        <a href="index.php"><img src="{{ asset('images/logo/'.$shop_info->logo_footer) }}" alt="logo" class="img-fluid"></a>
                    </div>
                </div>
                <div class="col-lg-3 col-sm-6 xs-mb30">
                    <div class="footer-menu">
                        <h4>Quick Links</h4>
                        <ul>
                            @if(count(allPages()) > 0)
                                @foreach(allPages() as $value)
                                    <li><a href="{{ url('page',str_replace(' ','-',$value->title))}}"><i class='lni lni-chevron-right'></i> {{ $value->title }}</a></li>
                                @endforeach
                            @endif
                        </ul>
                    </div>
                </div>
                <div class="col-lg-3 col-sm-6 xs-mb30">
                    <div class="footer-menu">
                        <h4>Individual user</h4>
                        <ul>
                            <li><a href="#"><i class='lni lni-chevron-right'></i> Create account</a>
                            <li>@if(Auth::user())
                                <a href="{{ route('user.logout') }}"><i class='lni lni-chevron-right'></i> Logout</a>
                                @else
                                <a href="{{ url('login') }}"><i class='lni lni-chevron-right'></i> Login</a>
                                @endif
                            </li>
                            <li><a href="#"><i class='lni lni-chevron-right'></i> FAQ</a></li>
                            <li><a href="#"><i class='lni lni-chevron-right'></i> Help</a></li>
                            <li><a href="#"><i class='lni lni-chevron-right'></i> Terms & Conditions</a></li>
                        </ul>
                    </div>
                </div>
                <div class="col-lg-3 col-sm-6 xs-mb30">
                    <div class="footer-menu contact-info">
                        <h4>Contact Us</h4>
                        <ul>
                            <li class="telephone"> <i class='lni lni-mobile'></i> {!! $shop_info->phone !!}
                            <li class="address"> <i class="lni lni-direction"></i> {!! $shop_info->address !!}</li>
                        </ul>
                    </div>
                </div>

    </div>
</div>
<div class="footer-secondary  p50" style="background-color:#F8F8F8;">
    <div class="container">
        <div class="row">
            <div class="col-lg-6 col-sm-12 xs-mb30">
                <div class="social-icons ">
                    <ul>
                        <li><a href="#"><i class="lni-facebook-filled"></i></a></li>
                        <li><a href="#"><i class="lni-twitter-filled"></i></a></li>
                        <li><a href="#"><i class="lni-youtube"></i></a></li>
                        <li><a href="#"><i class="lni-instagram-filled"></i></a></li>
                        <li><a href="#"><i class="lni-pinterest"></i></a></li>
                    </ul>
                </div>
            </div>
                <div class="col-lg-6 col-sm-12 col-xs-12">
                    <div class="footer-copyright text-r xs-text-c">
                        <span>{!! $shop_info->footer_text !!}</span>
                    </div>
                </div>
            </div>
        </div>
    </div>
</footer>