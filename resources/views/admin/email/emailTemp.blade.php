<!DOCTYPE html>
<html>
<head>
    <title>Email From {{ $shop_info->shop_name }}</title>
    <meta charset="utf-8">
    <meta http-equiv="x-ua-compatible" content="ie=edge">
    
    <meta name="viewport" content="width=device-width, initial-scale=1">
     <style type="text/css">
      body{font-family:-apple-system,BlinkMacSystemFont,"Segoe UI",Roboto,"Helvetica Neue",Arial,sans-serif,"Apple Color Emoji","Segoe UI Emoji","Segoe UI Symbol";font-size:1rem;font-weight:400;line-height:1.5;color:#212529;text-align:left;background-color:#fff;margin:0 auto;padding:0 auto;background-color:#e9ecef}div{display:block}.container{max-width:1140px;margin:auto!important}.row{display:flex;flex-wrap:wrap;margin-right:-15px;margin-left:-15px}.col-md-9{-webkit-box-flex:0;-ms-flex:0 0 75%;flex:0 0 75%;max-width:75%}.m-auto{margin:auto!important}.p-4{padding:1.5rem!important}.card{position:relative;display:-webkit-box;display:-ms-flexbox;display:flex;-webkit-box-orient:vertical;-webkit-box-direction:normal;-ms-flex-direction:column;flex-direction:column;min-width:0;word-wrap:break-word;background-color:#fff;background-clip:border-box;border:1px solid rgba(0,0,0,.125);border-radius:.25rem}.card-header:first-child{border-radius:calc(.25rem - 1px) calc(.25rem - 1px) 0 0}.text-center{text-align:center!important}.bg-danger{background-color:#dc3545!important}.card-header{padding:.5rem 1.25rem;margin-bottom:0;background-color:{{ $shop_info->theme_color}};border-bottom:1px solid rgba(0,0,0,.125)}.card-body{-webkit-box-flex:1;-ms-flex:1 1 auto;flex:1 1 auto;padding:1.25rem}.ml-3,.mx-3{margin-left:1rem!important}.card-title{margin-top:0;font-weight:500;margin-bottom:.75rem}p{margin-top:0;margin-bottom:1rem;display:block;margin-block-start:1em;margin-block-end:1em;margin-inline-start:0;margin-inline-end:0}address{display:block;font-style:italic}.card-footer{padding:.75rem 1.25rem;background-color:rgba(0,0,0,.03);border-top:1px solid rgba(0,0,0,.125)}.card-footer:last-child{border-radius:0 0 calc(.25rem - 1px) calc(.25rem - 1px)}
    </style>
</head>
<body>
<div class="container">
  <div class="row">
    <div class="col-md-9 m-auto p-4">
      <div class="card">
        <div class="card-header bg-{{ $shop_info->theme_color }} text-center">
          <a href="{{ url('/') }}">
            <img src="{{asset('images/logo/'.$shop_info->logo_header )}}" class="d-inline-block align-top" alt="{{ $shop_info->shop_name }}">
          </a>
        </div>
   
          <div class="card-body ml-3">
            <p class="card-title"><strong>Subject</strong> : {{ $details['subject'] }}</p><hr>
            <p class="card-text">{!! $details['text_body'] !!}</p>
            <address>
              {{ $shop_info->shop_name }}<br>
              Written by <a href="mailto:{{ $shop_info->email }}">{{ $shop_info->email }}</a>.<br>
              {{ $shop_info->phone }}<br>
              {{ $shop_info->address }}<br>
            </address>
          </div>
   
        <div class="card-footer text-center">
          Shop now : <a href="{{ url('/') }}">{{ $shop_info->shop_name }}</a>
        </div>
      </div>
    </div>
  </div>
</div>
</body>
</html>