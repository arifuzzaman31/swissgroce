<!DOCTYPE html>
<html lang="en">
  <head>
    <meta charset="utf-8">
    <title>User Order Report</title>
    <style>
    	.clearfix:after{content:"";display:table;clear:both}a{color:#5d6975;text-decoration:underline}body{position:relative;width:24cm;min-height:20cm;margin:0 auto;color:#001028;background:#fff;font-family:Arial,sans-serif;font-size:15px;font-family:Arial}header{padding:10px 0;margin-bottom:10px;}#logo{text-align:center;margin-bottom:10px;background: #e3106e;}#logo img{/*width:90px*/}h1{border-top:1px solid #5d6975;border-bottom:1px solid #5d6975;color:#5d6975;font-size:1.8em;line-height:1.4em;font-weight:400;text-align:center;margin:0 0 20px 0;}table{width:100%;border-collapse:collapse;border-spacing:0;margin-bottom:20px}table tr:nth-child(2n-1) td{background:#f5f5f5;padding:4px 0px;}table td,table th{text-align:center; line-height: 2em;}table th{padding:5px 20px;color:#5d6975;border-bottom:1px solid #c1ced9;white-space:nowrap;font-size: 16px;}footer{color:#5d6975;width:100%;height:30px;position:absolute;bottom:0;border-top:1px solid #c1ced9;padding:8px 0;text-align:center}
    </style>
    <script src="{{ asset('assets/js/jquery-3.2.1.min.js')}}"></script>
  </head>
  <body>
    <header class="clearfix">
      <div id="logo">
        <img src="{{asset('assets/image/logo.png')}}">
      </div>
      <h1>Order Report</h1>
    </header>
    <main>
      <table>
        <thead>
          <tr>
            <th>OrderID </th>
            <th>Date</th>
            <th>Item qty</th>
            <th>Payment Status</th>
            <th>Delivery</th>
            <th>Payment By</th>
            <th>Amount</th>
          </tr>
        </thead>
        <tbody>
        @foreach($order as $value)
          <tr>
            <td>{{ $value->id }}</td>
            <td>{{ $value->order_date }}</td>
            <td>{{ $value->total_item }}</td>
            <td>
              @if($value->payment_status == 1)
                <span>Paid</span>@else
                <span>Unpaid</span>@endif
            </td>
            <td>
              @if($value->status == 0)
                <span>Pending</span>
              @elseif($value->status == 1)
                <span>On Process</span>
              @elseif($value->status == 2)
              <span>On Delivery</span>
              @else <span>Delivery</span>@endif
            </td>
            <td>
              @if($value->payment_method == 0)
                <span>Not Paid</span>
              @elseif($value->payment_method == 1)
                <span>Cash</span>
              @elseif($value->payment_method == 2)
              <span>Paypal</span>
              @elseif($value->payment_method == 3)
              <span>Stripe</span>
              @else <span>SSL</span>@endif
            </td>
            <td>{{ $current_currency->symbol }} {{ $value->total_amount }}</td>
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