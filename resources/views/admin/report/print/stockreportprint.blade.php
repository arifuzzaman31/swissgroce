<!DOCTYPE html>
<html lang="en">
  <head>
    <meta charset="utf-8">
    <title>Stock Report</title>
    <style>
    	.clearfix:after{content:"";display:table;clear:both}a{color:#5d6975;text-decoration:underline}body{position:relative;width:21cm;min-height:20cm;margin:0 auto;color:#001028;background:#fff;font-family:Arial,sans-serif;font-size:12px;font-family:Arial}header{padding:10px 0;margin-bottom:30px;}#logo{text-align:center;margin-bottom:10px;background: {{ $shop_info->theme_color }} !important;}#logo img{/*width:90px*/}h1{border-top:1px solid #5d6975;border-bottom:1px solid #5d6975;color:#5d6975;font-size:2em;line-height:1.4em;font-weight:400;text-align:center;margin:0 0 20px 0;background:url(dimension.png)}#project{float:left}#project span{color:#5d6975;text-align:right;width:52px;margin-right:10px;display:inline-block;font-size:.8em}#company{float:right;}#company div,#project div{white-space:nowrap}table{width:100%;border-collapse:collapse;border-spacing:0;margin-bottom:20px}table tr:nth-child(2n-1) td{background:#f5f5f5}table td,table th{text-align:right;}table th{padding:5px 20px;color:#5d6975;border-bottom:1px solid #c1ced9;white-space:nowrap;font-weight:400}table .desc,table .service{text-align:left}table td{padding:13px;text-align:right}table td.desc,table td.service{vertical-align:top}table td.qty,table td.total,table td.unit{font-size:1.2em;text-align: right;}table td.grand{border-top:1px solid #5d6975;}#notices .notice{color:#5d6975;font-size:1.2em}footer{color:#5d6975;width:100%;height:30px;position:absolute;bottom:0;border-top:1px solid #c1ced9;padding:8px 0;text-align:center}
    </style>
    <script src="{{ asset('assets/js/jquery-3.2.1.min.js')}}"></script>
  </head>
  <body>
    <header class="clearfix">
      <div id="logo">
        <img src="{{asset('images/logo/'.$shop_info->logo_header )}}">
      </div>
      <h1>Stock Report</h1>
    </header>
    <main>
      <table>
        <thead>
          <tr>
            <th class="service">Product </th>
            <th>Brand </th>
            <th>Category</th>
            <th>Sub Category</th>
            <th>Current Stock</th>
          </tr>
        </thead>
        <tbody>
        @foreach($product as $value)
          <tr>
            <td class="service">{{ $value->product_name }}</td>
            <td class="qty">{{ $value->brand->brand_name }}</td>
            <td class="unit">{{ $value->category->category_name }}</td>
            <td class="total">{{ $value->sub_category->sub_category_name }}</td>
            <td class="unit">{{ $value->current_quantity }}</td>
          </tr>
        @endforeach
        </tbody>
      </table>
    </main>
    <footer>
      Invoice was created on a computer and is valid without the signature and seal.
    </footer>

<script>
  $(document).ready(function(){
    window.print();
    window.close();
  })
</script>
  </body>
</html>