<!DOCTYPE html>
<html>
<head>
    <title>Email From {{ $shop_info->shop_name }}</title>
    <link rel="stylesheet" href="{{ asset('admin-assets/css/bootstrap.min.css') }}">

    <style type="text/css">
    .register{
        background: -webkit-linear-gradient(left, #37b92fcf, #16496d);
        margin-top: 3%;
        padding: 3%;
    }
    .register-left{
        text-align: center;
        color: #fff;
        margin-top: 4%;
    }

    .register-right{
        background: #f8f9fa;
        border-top-left-radius: 10% 50%;
        border-bottom-left-radius: 10% 50%;
    }
    .register-left img{
        /*margin-top: 15%;*/
        margin-bottom: 5%;
        width: 25%;
        -webkit-animation: mover 2s infinite  alternate;
        animation: mover 1s infinite  alternate;
    }
    @-webkit-keyframes mover {
        0% { transform: translateY(0); }
        100% { transform: translateY(-20px); }
    }
    @keyframes mover {
        0% { transform: translateY(0); }
        100% { transform: translateY(-20px); }
    }
    .register-left p{
        font-weight: lighter;
        padding: 2%;
        /*margin-top: -9%;*/
    }
    .register .register-form{
        padding: 10%;
        margin-top: 10%;
    }
    .btnRegister{
        float: right;
        margin-top: 10%;
        border: none;
        border-radius: 1.5rem;
        padding: 2%;
        background: #0062cc;
        color: #fff;
        font-weight: 600;
        width: 50%;
        cursor: pointer;
    }
    .register .nav-tabs{
        margin-top: 3%;
        border: none;
        background: #0062cc;
        border-radius: 1.5rem;
        width: 28%;
        float: right;
    }
    .register .nav-tabs .nav-link{
        padding: 2%;
        height: 34px;
        font-weight: 600;
        color: #fff;
        border-top-right-radius: 1.5rem;
        border-bottom-right-radius: 1.5rem;
    }
    .register .nav-tabs .nav-link:hover{
        border: none;
    }
    .register .nav-tabs .nav-link.active{
        width: 100px;
        color: #0062cc;
        border: 2px solid #0062cc;
        border-top-left-radius: 1.5rem;
        border-bottom-left-radius: 1.5rem;
    }
    .register-heading{
        text-align: center;
        /*margin-top: 8%;*/
        padding-top: 1.3em;
        margin-bottom: -15%;
        color: #495057;
    }
</style>


</head>
<body>

    <div class="container register">
        <div class="row">
            <div class="col-md-3 col-3 register-left">
                <!-- <img src="{{ url('images/logo_seo.png') }}" alt=""/> -->
                <h3>Welcome</h3>
                <p>You Have an email from {{ $shop_info->shop_name }}<br>
                     Scroll to get the message.s
                  </p>
                <!-- <input type="submit" name="" value="Login"/><br/> -->
            </div>
            <div class="col-md-9 col-9 register-right">
   
                <div class="tab-content" id="myTabContent">
                    <div class="tab-pane fade show active" id="home" role="tabpanel" aria-labelledby="home-tab">
                        <h3 class="register-heading">Email From {{ $shop_info->shop_name }}</h3>
                        <div class="row register-form">
                            <div class="card">
                              <div class="card-body">
                                <h5 class="card-title">Subject :  {{ $details['subject'] }}</h5>
                                <h6 class="card-subtitle mb-2 text-muted"> <a href="">From:{{ $details['subject'] }}</a></h6>
                                <p class="card-text">
                                   {!! $details['text_body'] !!}
                                </p>
                                
                                <a href="#" class="card-link">Muka</a>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>

</div>
<script src="{{ asset('admin-assets/js/jquery-3.1.1.min.js') }}"></script>
<script src="{{ asset('admin-assets/js/popper.min.js') }}"></script>
<script src="{{ asset('admin-assets/js/bootstrap.js') }}"></script>
</body>
</html>