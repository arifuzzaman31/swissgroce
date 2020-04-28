<template>
<div>
<section class="order-track" v-if="order">
    <div class="bg-overlay pt50 pb50">
        <div class="container">
            <div class="row">
                <div class="col-lg-12 col-sm-12">
                    <div class="progressbar-track clearfix">
                        <ul class="progressbar progressbar-2">
                            <li 
                            :class="(order.status == 0 || order.status == 1 || order.status == 2 || order.status == 3 ) ?  'active' : ''">
                                <span>Panding</span>
                                <!-- <p>Thursday, April 23, 2020</p> -->
                            </li>
                            <li 
                            :class="(order.status == 1 || order.status == 2 || order.status == 3 ) ?  'active' : ''">
                                <span>On Process</span>
                                <!-- <p>Thursday, April 23, 2020</p> -->
                            </li>
                            <li :class="(order.status == 2 || order.status == 3 ) ?  'active' : ''">
                                <span>On Delivery</span>
                                <!-- <p>Thursday, April 23, 2020</p> -->
                            </li>
                            <li :class="order.status == 3  ?  'active' : ''">
                                <span>Delivered</span>
                                <!-- <p>Thursday, April 23, 2020</p> -->
                            </li>
                        </ul>
                    </div>
                </div>
            </div>
        </div>
    </div>
</section>


<section class="checkout">
    <div class="bg-overlay pt50 pb50">
        <div class="container">
            <div class="row">
                <div class="col-lg-12 col-sm-12">
                    <div class="form product-info bg-white bg-shadow">
                        <div class="heading  clearfix p10">
                            <h4 class="color-black">Cart Summary</h4>
                        </div>
                        <small class="heading heading-solid center-block heading-width-100 border-light"></small>
                        <div class="table-responsive">
                            <table class="">
                                <tbody>
                                    <tr>
                                        <td><i class='lni lni-close remove_cart'></i></td>
                                        <td class="quantity-td">
                                            <div class="quantity">
                                                <input type="button" value="-" class="minus">
                                                <input type="text" name="quantity" value="1" title="Qty" class="qty" size="4">
                                                <input type="button" value="+" class="plus">
                                            </div>
                                        </td>
                                        <td>
                                            <img src="assets/image/product/15-1.png" alt="product-image" class="img-fluid">
                                        </td>
                                        <td>
                                            <span class="title">Fruits and Vegetables Fruits and Vegetables Fruits and Vegetables</span>
                                            <span class="price">1x$10</span>
                                        </td>
                                        <td><span class="total">$10</span></td>

                                    </tr>
                                    <!-- product item-->
                                    <tr>
                                        <td><i class='lni lni-close remove_cart'></i></td>
                                        <td class="quantity-td">
                                            <div class="quantity">
                                                <input type="button" value="-" class="minus">
                                                <input type="text" name="quantity" value="1" title="Qty" class="qty" size="4">
                                                <input type="button" value="+" class="plus">
                                            </div>
                                        </td>
                                        <td>
                                            <img width="150" src="assets/image/product/15-1.png" alt="product-image" class="img-fluid">
                                        </td>
                                        <td> <span class="title">Fruits and Vegetables</span>
                                            <span class="price">3x$10</span>
                                        <td><span class="total">$30</span></td>

                                    </tr>
                                    <!-- product item-->
                                    <tr>
                                        <td><i class='lni lni-close remove_cart'></i></td>
                                        <td class="quantity-td">
                                            <div class="quantity">
                                                <input type="button" value="-" class="minus">
                                                <input type="text" name="quantity" value="1" title="Qty" class="qty" size="4">
                                                <input type="button" value="+" class="plus">
                                            </div>
                                        </td>
                                        <td>
                                            <img width="150" src="assets/image/product/15-1.png" alt="product-image" class="img-fluid">
                                        </td>
                                        <td> <span class="title">Fruits and Vegetables</span>
                                            <span class="price">10x$10</span>
                                        </td>
                                        <td><span class="total">$100</span></td>

                                    </tr>
                                    <!-- product item-->
                                    <tr>
                                        <td colspan="4"><span class="totitle">SubTotal</span></td>
                                        <td><span class="total">$140</span></td>
                                    </tr>
                                    <tr>
                                        <td colspan="4"><span class="totitle"> Delivery Change</span></td>
                                        <td><span class="total">$100</span></td>
                                    </tr>
                                    <tr>
                                        <td colspan="4"><span class="totitle">Total</span></td>
                                        <td><span class="total">$240</span></td>
                                    </tr>
                                </tbody>
                            </table>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
</section>  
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

                order : {},
                isLoading : false,
                order_id  : 1020,

			}
        },
        
        mounted(){
         this.getOrder();
        },

		methods : {
         getOrder(){
             this.isLoading = true;
             axios.post(base_url+'order-track',{order_id : this.order_id})
                  .then(response => 
                  {
                    this.order = response.data;
                    this.isLoading = false;
                  }
                  );
         }
     	}
 }

</script>