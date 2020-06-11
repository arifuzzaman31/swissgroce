<!DOCTYPE html>
<html>
<head>
	<title>Admin Login</title>
	@include('admin.include.header_asset')
</head>

<body class="gray-bg">

	    <div class="middle-box text-center loginscreen animated fadeInDown" style="padding-top: 0 !important">
        <div>
            <div>
                <h1 class="logo-name"><img class="img-fluid" src="{{ asset('images/logo/'.$shop_info->logo_footer)}}"></h1>
            </div>
            <h3>Welcome to {{ $shop_info->shop_name }}</h3>
             <p>

            </p>
            <p>Login as admin to control over.</p>

            <form class="m-t" role="form"  method="POST" action="{{ route('admin.login.submit') }}">
            	@csrf
                <div class="form-group">
                    <input type="email" class="form-control"  name="email" placeholder="Email Address" value="{{ old('email') }}" required="">
                    @if ($errors->has('email'))
					<span class="text-danger"><strong>{{ $errors->first('email') }}</strong></span>
					@endif
                </div>
                <div class="form-group">
                    <input type="password" class="form-control" placeholder="Password" required="" name="password">
                </div>   

<!--                 <div class="form-group">
                    	<input type="checkbox" name="remember" {{ old('remember') ? 'checked' : '' }} id="rememberme" class="filled-in chk-col-pink">
						<label for="rememberme">Remember Me</label>
                </div> -->
                <button type="submit" class="btn btn-primary block full-width m-b">Login</button>

                <a href="{{ route('password-change.request') }}"><small>Forgot password?</small></a>
            </form>

            @if(session()->has('error'))
            <h2 class="text-danger text-center">{!! session()->get('error') !!}</h2>
            @endif
  
        </div>
    </div>
	@include('admin.include.footer_asset')

</body>


</html>