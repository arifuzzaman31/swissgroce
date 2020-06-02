<template>
	<div id="order_invoice" class="modal fade" >
		<div class="modal-dialog modal-lg">
			<div class="modal-content">
				<div class="modal-header ">
					<button class="btn btn-default text-right" data-dismiss="modal">X</button>
				</div>
				<div class="modal-body">          
            <div class="row">
            <div class="col-sm-8 b-r"><h3 class="m-t-none">Order Items</h3>
              <div style="margin: 0px 10px;">
        <div class="row" style="margin-top: 10px;" v-if="!isLoading">
            <div class="table-responsive">
                <table class="table table-striped">
                    <thead>
                    <tr>
                        <th>PID </th>
                        <th>Name </th>
                        <th>Qty</th>
                        <th>Price </th>
                        <th>Total Price</th>
                    </tr>
                    </thead>
                    <tbody>
                    <tr v-for="value in orders" :key="value.id">
                        <td>{{ value.product_id }}</td>
                        <td>{{ value.product.product_name }}</td>
                        <td>{{ value.quantity }}</td>
                        <td>{{ currency.symbol }}{{ value.selling_price }}</td>
                        <td>{{ currency.symbol }}{{ value.total_selling_price }}</td>
                    </tr>
                    </tbody>
                </table>
            </div>   
        </div>

        <div class="col-md-12 text-center" v-else>
            <img :src="url+'images/loading.gif'">
        </div>
    </div>
            </div>
                <div class="col-sm-4"><h4>Message</h4>
                  <form @submit.prevent="save()" role="form">
                    <div class="form-group">
                      <label>Text *</label> 
                      <textarea v-model="form.message" rows="3" placeholder="Write some text..." class="form-control"></textarea>
                    </div>
                    <div class="form-group">
                      <div class="i-checks"><label> <input type="checkbox" v-model="form.chk_invoice" value="" checked="" > <i></i> Invoice * </label></div>
                      <div class="i-checks"><label> <input type="checkbox" v-model="form.chk_sms" value="" checked=""> <i></i> SMS * </label></div>
                    </div>               
                    <div class="form-group">
                      <button class="btn btn-primary btn-block">{{ button_name }}</button>
                    </div>
                  </form>
                </div>
              </div>
				</div>
			</div>
		</div>
	</div>
</template>

<script>
	
	import { EventBus } from  '../../../vue-assets';

	import Mixin from  '../../../mixin';

	export default {

		mixins : [Mixin],
        props : ['currency','shop_info'],
		data(){

			return {
        form : {
          order_id : '',
          message : '',
          chk_invoice : true,
          chk_sms : false
        },
				orders : [],
				isLoading : false,
        output: null,
        button_name : 'Send',
        url : base_url,
			}

		},

		mounted()
		{
			var _this = this;
			EventBus.$on('order-invoice',function(id){
                _this.orderinvoice(id);
				$('#order_invoice').modal('show');

			})

		},
		methods : {

			orderinvoice(id){
            this.isLoading = true;
            this.form.order_id = id;
            axios.get(base_url+'admin/order-invoice-send/'+id)
                 .then(response => {
                 	this.orders = response.data;
                 	this.isLoading = false;                 	
            })
			},

      save(){
         this.button_name = "Sending..."; 
         axios.post(base_url+'admin/send-sms-invoice-to-customer',this.form)
            .then(response => {
                if(response.data.status === 'success'){
                  $('#order_invoice').modal('hide');
                  this.resetForm();
                  this.successMessage(response.data);
                  this.button_name = "Send";
                  EventBus.$emit('order-created');
                } else {
                  this.button_name = "Save";
                  this.successMessage(response.data); 
                }              
            })
            .catch(err => {
                this.isloading = false;
                this.button_name = "Send";
                this.successMessage(err);
            })
         },

      resetForm(){
        this.form = {
          message : '',
          chk_invoice : false,
          chk_sms : false
        }
      }
    }

}

</script>

<style scoped="">
.modal-custom {
	max-width: 90% !important;
}

@media screen and (max-width: 573px)
{
	.modal-custom {
		max-width: 100% !important;
		background-color: #000 !important;
	}

}
</style>