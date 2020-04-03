<template>
<div>
<div class="row" v-if="!isLoading">
	<div class="col-lg-12 col-sm-12">
	    <div class="user-info bg-white bg-shadow table-responsive ">
	        <table class="table table-hover">
	            <thead>
	                <tr>
	                    <th scope="col">Code</th>
	                    <th scope="col">Date</th>
	                    <th scope="col">Amount</th>
	                    <th scope="col">Delivery Status</th>
	                    <th scope="col">Payment Status</th>
	                    <th scope="col">Options</th>
	                </tr>
	            </thead>
	            <tbody>
	                <tr v-for="order in orders.data" :key="order.id">
	                    <th scope="row">#{{ order.id }}</th>
	                    <td>{{ order.order_date }}</td>
	                    <td> {{ currency.symbol }}{{ order.total_amount }}</td>
	                    <td>
	                    	<span v-if="order.status == 0">Pending</span>
                            <span v-if="order.status == 1">On Process</span>
                            <span v-if="order.status == 2">On Delivery</span>
                            <span v-if="order.status == 3">Delivered</span></td>
	                    <td><i class='lni lni-shield color-green'></i>
	                    	<span v-if="order.payment_status == 1">Paid</span>
                            <span v-else>Unpaid</span>
	                    </td>
	                    <td><a href="#" class="button button-xs bg-dark2 color-white "> Order Details</a></td>
	                </tr>
	            </tbody>
	        </table>

	    </div>
	</div>
</div>
	    <pagination v-if="orders" :pageData="orders"></pagination>
		<div class="row" v-else>
	        <div class="col-md-12 text-center">
	            <img :src="url+'images/loading.gif'">
	        </div>            	
	    </div>
</div>
</template>

<script>
	import {EventBus} from  '../../../vue-assets';
	// import Pagination from  '../../admin/pagination/Pagination';
	import Pagination from  '../pagination/paginate.vue';
	import Mixin from  '../../../mixin';
	export default {
		props : ['currency'],
		mixins : [Mixin],
		components : { 'pagination' : Pagination },
		data(){
			return {
				orders : [],
				isLoading : false,
	            url : base_url
			}
		},
		mounted()
        {
        	this.fetchUserOrder();
        },
		methods : {
			fetchUserOrder: function(page = 1) {
				this.isLoading = true;
		        axios.get(base_url+'user-order-list?page='+page)
		        // axios.get(base_url+'user-order-list')
		        .then(response => {
		        	console.log(response.data);
		        	this.orders = response.data;
		        	this.isLoading = false;
		        })
	      	},

	      pageClicked(pageNo){
	        var vm = this;
	        vm.fetchUserOrder(pageNo);
	      },
		}
	}
</script>