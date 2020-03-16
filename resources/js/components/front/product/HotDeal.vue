<template>
	      <div class="container">
	      	<div class="row">
	      		<div class="col-md-12 offers">
	      			<div class="title text-center">
	      				<h4>Hot Deal</h4>
	      			</div>
	      		</div>
	      	</div>
            <div class="row offers" v-if="!isLoading">

                    <div class="col-lg-3 col-sm-6" v-for="value in hotProducts" :key="value.id">
                        <div class="offer">
                           <a href=""> <img v-lazy="value.feature_image" alt="product-image" class="img-fluid">
                           </a>
                            <div class="content">
                                <a href="#" class="name">{{ value.product_name }}</a>
                                <span class="regular-price" v-if="value.discount_status === 1">{{ currency.symbol }}{{ value.selling_price - value.discount_amount }}</span>                                
                                <span class="regular-price" v-else>{{ currency.symbol }}{{ value.selling_price }}</span>

                                <span class="discount-price" v-if="value.discount_status === 1 && value.discount_amount > 0">{{ currency.symbol }}{{ value.selling_price }}</span>

                                <a @click.prevent="addToCart(value.id,
                                value.product_name,
                                value.quantity_unit,
                                1,
                                value.current_quantity,
                                value.discount_status === 1 && value.discount_amount > 0 ? value.selling_price - value.discount_amount : value.selling_price,
                                value.feature_image)" href="#" class="button button-sm add_to_cart_button "> Add to card <i class="lni-shopping-basket"></i></a>
                            </div>
                        </div>
                    </div>

            </div>

            <div class="row" v-else>
                <div class="col-md-12 text-center">
                    <img :src="url+'images/loading.gif'">
                </div>            	
            </div>
        </div>
</template>

<script>
	import {EventBus} from  '../../../vue-assets';
	import Mixin from  '../../../mixin';

	export default {
		props : ['currency'],
    mixins : [Mixin],
        data(){
           
           return {
            
            hotProducts : [],
            isLoading : false,
            url : base_url,

           }

        },

        mounted()
        {
        	this.getDeals();
        },

        methods : {
       
         getDeals()
         {
           this.isLoading = true;
           axios.get(base_url+'hot-deal')
           .then(response => {
           	this.hotProducts    = response.data.data;
           	this.isLoading = false;
           });
         },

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