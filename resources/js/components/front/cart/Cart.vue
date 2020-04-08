<template>
<div>
   <div data-hide="" class="sidebar_right " id="hidden_right">
       <div class="sidebar_right_inner">
           <a class="sidebar_right_close"><i class='lni lni-close'></i></a>
       </div>
       <div class="slider_right_content " style="opacity: 1;">
           <h2>My cart(<span class="cart-pro-count">{{ cartCount }}</span>)</h2>

           <div v-if="shipping.shipping_status == 1">
             <span class="shipping-discount" v-if="shipping.discount_status == 1 && cartTotal < shipping.order_amount">Shop {{ currency.symbol }}{{ shipping.order_amount - cartTotal | formatPrice  }} more and save {{ currency.symbol }}{{ shipping.discount_amount  }}</span>             

             <span class="shipping-discount bg-success" v-else-if="shipping.discount_status == 1 && cartTotal > shipping.order_amount">You have saved {{ currency.symbol }}{{ shipping.discount_amount  }} fee</span>

             <span class="shipping-discount" v-else>Shipping Cost {{ currency.symbol }}{{ shipping.shipping_amount  }}</span>
           </div>          

            <div v-else>
             <span class="shipping-discount bg-success">Free Shipping</span>
           </div>
           


           <ul class="slider_right_product">

               <!--cart empty icon-->
                
               <!--cart product-->
               <table class="table-responsive" v-if="cartCount > 0">
                   <tbody>
                       <tr v-for="(value,index) in cartItems" :key="index">
                           <td>
                               <i title="Add one more" @click="updateCart(value.rowId,'increment')" class='lni lni-plus'></i>
                               <input type="text" :id="index" :value="value.qty" class="field" />
                               <i title="Remove one" @click="updateCart(value.rowId,'decrement')" class='lni lni-minus'></i>
                           </td>
                           <td>
                               <img width="150" v-lazy="value.options.image" alt="product-image" class="img-fluid">
                           </td>
                           <td>
                               <span class="title">{{ value.name }}</span>
                               <span class="price">{{ currency.symbol }}{{ value.price | formatPrice }}</span>

                               <span class="price discount-price" v-if="value.options.discount > 0">{{ currency.symbol }}{{ value.price + value.options.discount | formatPrice }}</span>
                           </td>
                           <td>{{ currency.symbol }}{{ value.qty * value.price | formatPrice }}</td>
                           <td><a @click.prevent="removeItem(value.rowId)" href=""><i class='lni lni-close '></i></a></td>
                       </tr>

                   </tbody>
               </table>

                <div class="cart-empty" v-else>
                   <div class="icon">
                       <i class='lni lni-shopping-basket'></i>
                   </div>
                   <span>Your shopping bag is empty. Start shopping now.</span>
               </div>
           </ul>
           <div class="slider-right__money p10" v-if="cartCount > 0">
               <span>Subtotal: </span>
               <strong class="float-right">
                   <span class="woocommerce-Price-amount amount">
                       <span class="woocommerce-Price-currencySymbol">{{ currency.symbol }}</span>{{ cartTotal | formatPrice }}</span>
               </strong>
           </div>
           <a v-if="cartCount > 0" class="slider_right_order" :href="url+'checkout'">Checkout</a>
       </div>

   </div>


   <div class="cart-right ">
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
    mixins : [Mixin],
    props : ['currency'],
   data(){
    return {
     // search_keyword : {}
     url : base_url,
     shipping : {},
    }
   },

   mounted()
   {

    this.$store.dispatch("getCart");
    this.getShipping();

   },

   methods : {
    removeItem(id)
    {
      axios.get(base_url+'cart/remove/'+id)
          .then(response => {
            this.$store.dispatch("getCart");
          })
    },

    updateCart(id,status)
    {
      axios.get(base_url+'cart/update/'+id+'/'+status)
           .then(response => {
            
            if(response.data.status === 'success'){
             this.$store.dispatch("getCart");
            }
            else
            {
              this.successMessage(response.data);
            }

           })
    },
    getShipping()
    {
     axios.get(base_url+'get-shipping')
           .then(response => {
            this.shipping = response.data;
           });
    }
   },

   computed : 
   {

    cartCount(){

      return this.$store.getters.cart_count;
    },    

    cartTotal(){

      return this.$store.getters.cart_total;
    },
    isLoading(){

      return this.$store.getters.cart_loading;
    },    

    cartItems(){

      return this.$store.getters.cart_items;

    },



   }

  }
</script>

<style scoped="">

  .shipping-discount {
    height: 30px;
    line-height: 30px;
    background: #E3106E;
    display: block;
    color: #fff;
    padding-left: 5px;
    font-weight: 700;
    font-size: 14px;
  }
  .discount-price{
  text-decoration: line-through;
  color: red;
}

</style>



