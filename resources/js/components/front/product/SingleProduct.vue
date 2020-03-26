<template>
                    <div class="offer">
                           <a :href="url+'product/'+product.id+'/'+product.product_slug"> <img v-lazy="product.feature_image" alt=".webp not supported in safari" class="img-fluid">
                           </a>
                            <div class="content">
                                <a :href="url+'product/'+product.id+'/'+product.product_slug" class="name">{{ product.product_name }}</a>
                                <span class="regular-price" v-if="product.discount_status == 1">{{ currency.symbol }}{{ product.selling_price - product.discount_amount }}</span>                                
                                <span class="regular-price" v-else>{{ currency.symbol }}{{ product.selling_price }}</span>

                                <span class="discount-price" v-if="product.discount_status == 1 && product.discount_amount > 0">{{ currency.symbol }}{{ product.selling_price }}</span>

                                <a @click.prevent="addToCart(product.id,
                                product.product_name,
                                product.quantity_unit,
                                1,
                                product.current_quantity,
                                product.discount_status == 1 && product.discount_amount > 0 ? product.selling_price - product.discount_amount : product.selling_price,
                                product.feature_image)" href="#" class="button button-sm add_to_cart_button "> Add to card <i class="lni-shopping-basket"></i></a>
                            </div>
                        </div>  
</template>

<script>
    import {EventBus} from  '../../../vue-assets';
    import Mixin from  '../../../mixin';

    export default {
        props : ['currency','product'],
    mixins : [Mixin],
        data(){
           
           return {

            url : base_url,

           }

        },

        methods : {
        addToCart(id,product_name,qty_unit,qty,current_qty,price,product_image)
        {
          
          axios.post(base_url+'add-to-cart',{
            'id'            : id,
            'product_name'  : product_name,
            'qty_unit'      : qty_unit,
            'qty'           : qty,
            'current_qty'   : current_qty,
            'price'         : price,
            'product_image' : product_image
          })
          .then(response => {
           
           if (response.data.status === 'success'){
            this.successMessage(response.data);
            // dispatch a store commit 
            this.$store.dispatch("getCart");
           }
           else
           {
            this.successMessage(response.data);
           }

          })


        }

        }
    }   
</script>

