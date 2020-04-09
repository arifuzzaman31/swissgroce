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

                    <div class="col-6 col-lg-3 col-sm-6" v-for="value in hotProducts" :key="value.id">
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

        }
	}	
</script>