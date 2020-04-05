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
					        <table class="table table-hover">
					            <thead>
					                <tr>
					                    <th scope="col">Product</th>
					                    <th scope="col">Brand</th>
					                    <th scope="col">Category</th>
					                    <th scope="col">Sub Category</th>
					                    <th scope="col">Qty</th>
					                    <th scope="col">Price</th>
					                </tr>
					            </thead>
					            <tbody>
					                <tr v-for="value in detials_info.data" :key="value.id">
					                    <td>{{ value.product.product_name }}</td>
					                    <td>{{ value.brand.brand_name }}</td>
					                    <td>{{ value.category.category_name }}</td>
					                    <td>{{ value.sub_category.sub_category_name }}</td>
					                    <td>{{ value.quantity }}</td>
					                    <td>{{ value.total_selling_price }}</td>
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
					<div class="col-9">
					    <pagination v-if="detials_info" :pageData="detials_info"></pagination>
					</div>
					<div class="col-3 mt-4">
					    <a :href="url+'user-order-details-pdf/'+order_no" class="btn btn-primary btn-sm">PDF</a>

					    <a :href="url+'user-order-details-print/'+order_no" target="_blank" class="btn btn-primary btn-sm ml-1">Print</a>
					</div>
				</div>
			</div>
		</div>
	</div>
</div>

</template>


<script>
	
	import {EventBus} from  '../../../vue-assets';
	import Pagination from  '../pagination/paginate.vue';
	import Mixin from  '../../../mixin';

	export default {
		// props : ['currency'],
		mixins : [Mixin],
		components : { 'pagination' : Pagination },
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

			userOrderDetails(page=1){
  				// this.order_no = id
  				this.isLoading = true
             axios.get(base_url+'user/order/'+this.order_no+'/details?page='+page)
                .then(response => {
                	// console.log(response.data)
  					this.detials_info = response.data
                	this.isLoading = false
                })
                .catch(err => console.log(err))

        	},

        	pageClicked(pageNo){
		        var vm = this;
		        vm.userOrderDetails(pageNo);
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