<template>
<div>
   <div data-hide="" class="sidebar_right " id="hidden_right">
       <div class="sidebar_right_inner">
           <a class="sidebar_right_close"><i class='lni lni-close'></i></a>
       </div>
       <div class="slider_right_content " style="opacity: 1;">
           <h2>My cart(<span class="cart-pro-count">1</span>)</h2>


           <ul class="slider_right_product">
               <div class="cart-empty">
                   <div class="icon">
                       <i class='lni lni-shopping-basket'></i>
                   </div>
                   <span>Your shopping bag is empty. Start shopping now.</span>
               </div>
               <!--cart empty icon-->

               <!--cart product-->
               <table class="table-responsive">
                   <tbody>
                       <tr>
                           <td>
                               <i class='lni lni-chevron-up sub'></i>
                               <input type="text" id="1" value="0" class="field" />
                               <i class='lni lni-chevron-down add'></i>
                           </td>
                           <td>
                               <img width="150" src="assets/image/product/15-1.png" alt="product-image" class="img-fluid">
                           </td>
                           <td>
                               <span class="title">Fruits and Vegetables</span>
                               <span class="price">$10</span>
                           </td>
                           <td>$100</td>
                           <td><i class='lni lni-close remove_cart'></i></td>
                       </tr>
                       <!-- product item-->
                       <tr>
                           <td>
                               <i class='lni lni-chevron-up sub'></i>
                               <input type="text" id="1" value="0" class="field" />
                               <i class='lni lni-chevron-down add'></i>
                           </td>
                           <td>
                               <img width="150" src="assets/image/product/15-1.png" alt="product-image" class="img-fluid">
                           </td>
                           <td> <span class="title">Fruits and Vegetables</span>
                               <span class="price">$10</span></td>
                           <td>$10</td>
                           <td><i class='lni lni-close remove_cart'></i></td>
                       </tr>
                       <!-- product item-->
                       <tr>
                           <td>
                               <i class='lni lni-chevron-up sub'></i>
                               <input type="text" id="1" value="0" class="field" />
                               <i class='lni lni-chevron-down add'></i>
                           </td>
                           <td>
                               <img width="150" src="assets/image/product/15-1.png" alt="product-image" class="img-fluid">
                           </td>
                           <td> <span class="title">Fruits and Vegetables</span>
                               <span class="price">$10</span>
                           </td>
                           <td>$10</td>
                           <td><i class='lni lni-close remove_cart'></i></td>
                       </tr>
                       <!-- product item-->

                   </tbody>
               </table>
           </ul>
           <div class="slider-right__money p10">
               <span>Subtotal: </span>
               <strong class="float-right">
                   <span class="woocommerce-Price-amount amount">
                       <span class="woocommerce-Price-currencySymbol">$</span>18.00</span>
               </strong>
           </div>
           <a class="slider_right_order" href="https://wall-f.com/checkout/">Checkout</a>
       </div>

   </div>


   <div class="cart-right">
       <a class="sidebar_right_cart" style="">
           <i class='lni lni-shopping-basket'></i>
           <div class="cart-count">
               <span class="cart-text">Items</span>
               <span class="cart_count" style="opacity: 1;">{{ cartCount }}</span>
           </div>
       </a>
   </div>
   </div>
</template>

<script>
  import {EventBus} from  '../../../vue-assets';
  import Mixin from  '../../../mixin';

  export default {
 
   data(){
    return {

    }
   },

   mounted()
   {

    this.$store.dispatch("getCart");

   },

   methods : {

   },

   computed : 
   {

    cartCount(){

      return this.$store.getters.cart_count;
    }

   }

  }
</script>