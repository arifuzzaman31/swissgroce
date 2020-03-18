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
   <single-product :currency="currency" :product="value">  
   </single-product>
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
  import SingleProduct from './SingleProduct';

	export default {
		props : ['currency'],
    mixins : [Mixin],
    components : {
     'single-product' : SingleProduct,
    },    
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