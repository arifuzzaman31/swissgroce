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
            <form class="m-t" role="form"  method="POST" action="{{ route('admin.confirm.password') }}">
                @csrf
                <div class="form-group">
                    <input type="password" class="form-control"  name="password" placeholder="Enter Password" value="{{ old('password') }}" required="">
                    @if ($errors->has('password'))
                    <span class="text-danger"><strong>{{ $errors->first('password') }}</strong></span>
                    @endif
                </div>
                <div class="form-group">
                    <input type="password" class="form-control"  name="password_confirmation" placeholder="Confirm Password" value="{{ old('password') }}" required="">
                </div>
                <input type="hidden" name="identity" value="{{ $token }}">
                <button type="submit" class="btn btn-primary block full-width m-b">Confirm Password</button>

            </form>
        </div>
    </div>

    @include('admin.include.footer_asset')

</body>
</html>