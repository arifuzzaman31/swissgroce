<template>
<div id="modal-form" class="modal fade" aria-hidden="true">
	<div class="modal-dialog modal-custom">
		<div class="modal-content">
			<div class="modal-header text-right">
				<h3 class="modal-title">Details of Oeder no: <strong>{{ order_no }}</strong></h3>
				<button class="btn btn-default" data-dismiss="modal">X</button>
			</div>
			<div class="modal-body">
				<div class="row" v-if="!isLoading">
					<div class="col-lg-12 col-sm-12">
					    <div class="user-info bg-white bg-shadow table-responsive ">
					        <table class="table">
					            <thead>
					                <tr>
					                    <th scope="col">Image</th>
                                        <th scope="col">Name</th>
					                    <th scope="col">Qty</th>
					                    <th scope="col">Unit Price</th>
					                    <th scope="col">Total Price</th>
					                </tr>
					            </thead>
					            <tbody>
					                <tr v-for="value in detials_info" :key="value.id">
					                    <td><img v-lazy="url+'images/product/feature/'+value.product.product_image" alt=".webp not supported in safari" height="40" width="50"></td>					                	
					                    <td>{{ value.product.product_name }} <br> <small>{{ value.product.quantity_unit }}</small></td>
					                    <td>{{ value.quantity }}</td>
					                    <td>
					                    	{{ currency.symbol }} {{ value.selling_price | formatPrice }}
                                         <span class="discount-price" v-if="value.unit_discount > 0">{{ currency.symbol }} {{ value.selling_price + value.unit_discount }}</span>
					                    </td>
					                    <td>{{ currency.symbol }} {{ value.total_selling_price | formatPrice }}</td>
					                </tr>
					            </tbody>
					        </table>

					    </div>
					</div>
				</div>
			    
				<div class="row" v-else>
			        <div class="col-md-12 text-center">
			            <img :src="url+'images/loading.gif'">
			        </div>            	
			    </div>
			    <div class="row">
					<div class="col-10">
					</div>
					<div class="col-2 mt-4">
					    <a :href="url+'user-order-details-pdf/'+order_no" class="btn btn-primary float-center btn-sm">PDF</a>

					    <!-- <a :href="url+'user-order-details-print/'+order_no" target="_blank" class="btn btn-primary btn-sm ml-1">Print</a> -->
					</div>
				</div>
			</div>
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
				detials_info : [],
				order_no : null,
				url : base_url,
				isLoading : false
			}
		},

		mounted(){
			var _this = this
			var _symb = $
			EventBus.$on('view-details',function(id){
				_this.order_no = id
				_symb("#modal-form").modal('show')
				_this.userOrderDetails()
			})
		},

		methods : {

			userOrderDetails(){
  				// this.order_no = id
  				this.isLoading = true
             axios.get(base_url+'user/order/'+this.order_no+'/details')
                .then(response => {
                	// console.log(response.data)
  					this.detials_info = response.data
                	this.isLoading = false
                })
                .catch(err => console.log(err))

        	},
     	}
 }

</script>

<style scoped="">
.modal-custom {

	max-width: 70% !important;

}

@media screen and (max-width: 573px)
{
	.modal-custom {

		max-width: 100% !important;
		background-color: #000 !important;
	}

}
</style>