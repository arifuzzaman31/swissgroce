<!DOCTYPE html>
<html lang="en">
<head>
    <title>Password Reset</title>
    <meta charset="utf-8">
    <meta http-equiv="x-ua-compatible" content="ie=edge">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <style type="text/css">
      body{font-family:-apple-system,BlinkMacSystemFont,"Segoe UI",Roboto,"Helvetica Neue",Arial,sans-serif,"Apple Color Emoji","Segoe UI Emoji","Segoe UI Symbol";font-size:1rem;font-weight:400;line-height:1.5;color:#212529;text-align:left;margin:0 auto;padding:0 auto;background-color:#e9ecef}div{display:block}.container{max-width:900px;margin:auto!important}.row{display:flex;flex-wrap:wrap;margin-right:-15px;margin-left:-15px}.col-md-9{-webkit-box-flex:0;-ms-flex:0 0 75%;flex:0 0 75%;max-width:75%}.m-auto{margin:auto!important}.p-4{padding:1.5rem!important}.card{position:relative;display:-webkit-box;display:-ms-flexbox;display:flex;-webkit-box-orient:vertical;-webkit-box-direction:normal;-ms-flex-direction:column;flex-direction:column;min-width:0;word-wrap:break-word;background-color:#fff;background-clip:border-box;border:1px solid rgba(0,0,0,.125);border-radius:.25rem}.card-header:first-child{border-radius:calc(.25rem - 1px) calc(.25rem - 1px) 0 0}.text-center{text-align:center!important}.btn{display:inline-block;font-weight:400;text-align:center;white-space:nowrap;vertical-align:middle;-webkit-user-select:none;-moz-user-select:none;-ms-user-select:none;user-select:none;border:1px solid transparent;padding:.375rem .75rem;font-size:1rem;line-height:1.5;border-radius:.25rem;transition:color .15s ease-in-out,background-color .15s ease-in-out,border-color .15s ease-in-out,box-shadow .15s ease-in-out}.btn:focus,.btn:hover{text-decoration:none}a{text-decoration:none}.btn-primary{color:#fff;background-color:#007bff;border-color:#007bff}.card-header{padding:.5rem 1.25rem;margin-bottom:0;background-color:{{ $shop_info->theme_color }};}.ml-3,.mx-3{margin-left:1rem!important}.card-title{margin-top:.75em;font-size: 1.3em;font-weight:500;margin-bottom:.75rem}p{margin-top:0;margin-bottom:1rem;display:block;margin-block-start:1em;margin-block-end:1em;margin-inline-start:0;margin-inline-end:0}.card-footer{padding:.75rem 1.25rem;background-color:rgba(0,0,0,.03);border-top:1px solid rgba(0,0,0,.125)}.card-footer:last-child{border-radius:0 0 calc(.25rem - 1px) calc(.25rem - 1px)}
    </style>
</head>
<body>
<div class="container">
  <div class="row">
    <div class="col-md-9 m-auto p-4">
      <div class="card text-center">
        <div class="card-header bg-{{ $shop_info->theme_color }}">
          <a href="{{ url('/') }}">
            <img src="{{asset('images/logo/'.$shop_info->logo_header )}}" class="d-inline-block align-top" alt="{{ $shop_info->shop_name }}">
          </a>
        </div>
        <div class="card-body">
          <p class="card-title">Reset Your Password</p>
          <p class="card-text">Tap the button below to reset your customer account password. If you didn't request a new password, you can safely delete this email.</p>
          <a href="{{ $token }}" class="btn btn-primary">Reset Your Password</a>

          <p class="card-text mt-4">If that doesn't work, copy and paste the following link in your browser: <a href="{{ $token }}" target="_blank">{{ $token }}</a></p>
        </div>
        <div class="card-footer text-muted">
          Shop now : <a href="{{ url('/') }}">{{ $shop_info->shop_name }}</a>
        </div>
      </div>
    </div>
  </div>
</div>
</body>
</html>