<!-- start cart  -->
          @php
            $currency = getCurrentCurrency();
            @endphp
   <cart :currency="{{ $currency }}" :shop_info="{{ $shop_info }}"></cart>
<!-- end cart  -->