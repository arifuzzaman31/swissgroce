<!DOCTYPE html>
<html>
<head>
    <title>Admin Login</title>
    @include('admin.include.header_asset')
</head>

<body class="gray-bg">

        <div class="middle-box text-center loginscreen animated fadeInDown">
        <div>
            <div>

                <h1 class="logo-name">SG+</h1>

            </div>
            <h3>Welcome to SwissGroce</h3>
             <p>

            </p>
            <p>Login as admin to control over.</p>
            @if (session('resent'))
                <div class="alert alert-success" role="alert">
                    {{ session()->get('resent') }}
                </div>
            @endif
            <form class="m-t" role="form"  method="POST" action="{{ route('admin.chkmail.password') }}">
                @csrf
                <div class="form-group">
                    <input type="email" class="form-control"  name="email" placeholder="Email Address" value="{{ old('email') }}" required="">
                    @if ($errors->has('email'))
                    <span class="text-danger"><strong>{{ $errors->first('email') }}</strong></span>
                    @endif
                </div>
                <button type="submit" class="btn btn-primary block full-width m-b">Send Password Reset Link</button>

            </form>

            @if(session()->has('error'))
            <h2 class="text-danger text-center">{!! session()->get('error') !!}</h2>
            @endif
  
        </div>
    </div>

    


    @include('admin.include.footer_asset')

</body>


</html>