<template>
	<div id="order_invoice" class="modal fade" >
		<div class="modal-dialog modal-lg">
			<div class="modal-content">
				<div class="modal-header ">
					<button class="btn btn-default text-right" data-dismiss="modal">X</button>
				</div>
				<div class="modal-body">
               
                <header class="clearfix">
                  <div id="logo">
                    <img :src="url+'images/logo/'+shop_info.logo_header">
                  </div>
                </header>
                <main>
                  <table>
                    <thead>
                      <tr>
                        <th>Name</th>
                        <th>Qty</th>
                        <th>Unit Price</th>
                        <th>Total Price</th>
                      </tr>
                    </thead>
                    <tbody>
                      <tr v-for="value in orders">
                        <td>{{ value.product.product_name }}</td>
                        <td>{{ value.quantity }}</td>
                        <td>{{ value.selling_price }}
                          <sub v-if="value.unit_discount > 0"><del><small>{{ value.selling_price + value.unit_discount }}</small></del></sub>
                        </td>
                        <td>{{ value.total_selling_price }}</td>
                      </tr>
                    </tbody>
                  </table>
                </main>
                <footer>
                  Invoice was created on a computer and is valid without the signature and seal.
                </footer> 
				</div>
			</div>
		</div>
	</div>
</template>

<script>
	
	import {EventBus} from  '../../../vue-assets';

	import Mixin from  '../../../mixin';

	export default {

		mixins : [Mixin],
        props : ['currency','shop_info'],
		data(){

			return {
				orders : [],
				isLoading : false,
                output: null,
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
            axios.get(base_url+'admin/order-invoice-send/'+id)
                 .then(response => {
                 	this.orders = response.data;
                    console.log(response.data);
                 	this.isLoading = false;                 	
                 })
			},

        }

    }

</script>

<style scoped="">
.modal-custom {
	max-width: 90% !important;
}
.modal-body {
    padding: 0px !important;
}
.clearfix:after{content:"";display:table;clear:both}a{color:#5d6975;text-decoration:underline}body{position:relative;width:24cm;min-height:20cm;margin:0 auto;color:#001028;background:#fff;font-family:Arial,sans-serif;font-size:15px;font-family:Arial}header{padding:10px 0;margin-bottom:10px;line-height: 1.3;}#logo{text-align:center;margin-bottom:10px;background: pink !important;}#logo img{/*width:90px*/}#project{float:left}#project span{color:#5d6975;text-align:right;width:64px;margin-right:10px;display:inline-block;font-size:.8em}#company{float:right;}#company div,#project div{white-space:nowrap}h1{border-top:1px solid #5d6975;border-bottom:1px solid #5d6975;color:#5d6975;font-size:1.8em;line-height:1.4em;font-weight:400;text-align:center;margin:0 0 20px 0;}table{width:100%;border-collapse:collapse;border-spacing:0;margin-bottom:20px}table tr:nth-child(2n-1) td{background:#f5f5f5;padding:4px 0px;}table td,table th{text-align:center; line-height: 2em;}table th{padding:5px 20px;color:#5d6975;border-bottom:1px solid #c1ced9;white-space:nowrap;font-size: 16px;}table td.total{font-size:1.2em; line-height: 1.4em;}table td.grand{border-top:1px solid #5d6975;}table td.unit{text-align: right;}footer{color:#5d6975;width:100%;height:30px;position:absolute;bottom:0;border-top:1px solid #c1ced9;padding:8px 0;text-align:center}
@media screen and (max-width: 573px)
{
	.modal-custom {
		max-width: 100% !important;
		background-color: #000 !important;
	}

}
</style>