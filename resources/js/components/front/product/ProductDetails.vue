<template>
	<div>
		<section class="product-details mt30">
			<div class="container">
				<div class="row">
					<div class="col-lg-6  col-sm-12">
						<div class="products-slider" style="overflow:hidden;">
							<div class="big-img">
								<div class="zoom-left">
									<img class="img-fluid" style="" id="product_zoom" v-lazy="product.feature_image" :data-zoom-image="product.feature_image" />

									<div id="product_small" class="mt10">
										<a href="#" class="elevatezoom-gallery" :data-image="product.feature_image" :data-zoom-image="product.feature_image">
											<img v-lazy="product.feature_image" width="100" class="img-fluid" />
										</a>                                        
										<a v-for="(value,index) in product.multiple_image" href="#" class="elevatezoom-gallery" :data-image="value.image" :data-zoom-image="value.image">
											<img v-lazy="value.image" width="100" class="img-fluid" />
										</a>
									</div>
								</div>
							</div>
						</div>
					</div>
					<!-- left product end-->

					<div class="col-lg-6  col-sm-12">
						<div class="pro-det-right">
							<h3>{{ product.product_name }}</h3>
							<div class="pro-items">
								<span class="item-number">{{ product.quantity_unit }}</span>
							</div>
							<div class="price">
								<span class="price-name">PRICE:</span>
								<span class="price-number" v-if="product.discount_status == 1">{{ currency.symbol }}{{ product.selling_price - product.discount_amount | formatPrice }}</span>

								<span class="price-number" v-else>{{ currency.symbol }}{{ product.selling_price | formatPrice }}</span>

								<span class="discount-price" v-if="product.discount_status == 1 && product.discount_amount > 0">{{ currency.symbol }}{{ product.selling_price | formatPrice }}</span>
							</div>
<!--                             <div class="rating">
                                <div class="icon">
                                    <i class='lni lni-star-filled'></i>
                                    <i class='lni lni-star-filled'></i>
                                    <i class='lni lni-star-filled'></i>
                                    <i class='lni lni-star-filled'></i>
                                    <i class='lni lni-star'></i>
                                    <span>128 Reviews</span>
                                </div>
                            </div> -->

                            <div class="pro-avai">
                            	<span class="item-name">AVAILABLE: </span>
                            	<span class="item-val" v-if="product.current_quantity > 0">YES</span>                                
                            	<span class="item-val" v-else>NO</span>
                            </div>
                            <div class="short-des" v-if="product.product_description">
                            	<p>{{ product.product_description | strippedContent }}</p>
                            </div>
                            <div class="quantity-select">
                            	<span class="minus">QUANTITY:</span>
                            	<div class="num">
                            		<i @click="cart.qty++" class="lni lni-plus"></i>
                            		<input type="text" id="2" v-model="cart.qty" min="1" class="field">
                            		<i @click="cart.qty > 1 ? cart.qty-- : cart.qty = 1" class="lni lni-minus"></i>
                            	</div>
                            </div>


                            <span class="button-wrapper">
                            	<a @click.prevent="addToCart(product.id,
                            		product.product_name,
                            		product.quantity_unit,
                            		cart.qty,
                            		product.current_quantity,
                            		product.discount_status == 1 && product.discount_amount > 0 ? product.selling_price - product.discount_amount : product.selling_price,
                            		product.feature_image)" class="button btn-cart" href="">
                            		<i class="lni lni-shopping-basket"></i>
                            		Add to Cart
                            	</a>
                            </span>
<!--                             <span class="button-wrapper">
                                <a class="button btn-fav" href="#">
                                    <i class='lni lni-heart'></i>
                                    add to favourites
                                </a>
                            </span> -->
                            <div class="follow ">
                            	<span>share:</span>
                            	<a class="entry" href="#"><i class='lni lni-facebook-filled'></i></a>
                            	<a class="entry" href="#"><i class='lni lni-twitter-filled'></i></a>
                            	<a class="entry" href="#"><i class='lni lni-linkedin-original'></i></a>
                            	<a class="entry" href="#"><i class='lni lni-pinterest'></i></a>
                            </div>
                        </div>
                    </div>
                    <!-- product details end-->
                </div>
            </div>
        </section>

        <section class="details-tab mt50 ">
        	<div class="container">
        		<div class="row">
        			<div class="navbar navbar-light bg-faded navbar-custom">
        				<div class="nav nav-pills nav-custom" id="myTab">
        					<a class="nav-item nav-link active" href="#des-1" data-toggle="tab">Description</a>
        					<a class="nav-item nav-link" href="#des-2" data-toggle="tab">
        					Review</a>
        					<a class="nav-item nav-link" href="#des-3" data-toggle="tab">Description</a>
        				</div>
        			</div> <!-- Tab panes -->
        			<div class="tab-content custom-content">
        				<div class="tab-pane active" id="des-1">

        					<p>Vivamus in tempor eros. Phasellus rhoncus in nunc sit amet mattis. Integer in ipsum vestibulum, molestie arcu ac, efficitur tellus. Phasellus id vulputate erat.</p>
        					<p>Vivamus in tempor eros. Phasellus rhoncus in nunc sit amet mattis. Integer in ipsum vestibulum, molestie arcu ac, efficitur tellus. Phasellus id vulputate erat.</p>
        					<p>Vivamus in tempor eros. Phasellus rhoncus in nunc sit amet mattis. Integer in ipsum vestibulum, molestie arcu ac, efficitur tellus. Phasellus id vulputate erat.</p>

        				</div>
        				<div class="tab-pane" id="des-2">
        					<p>Vivamus in tempor eros. Phasellus rhoncus in nunc sit amet mattis. Integer in ipsum vestibulum, molestie arcu ac, efficitur tellus. Phasellus id vulputate erat.</p>
        					<p>Vivamus in tempor eros. Phasellus rhoncus in nunc sit amet mattis. Integer in ipsum vestibulum, molestie arcu ac, efficitur tellus. Phasellus id vulputate erat.</p>
        					<p>Vivamus in tempor eros. Phasellus rhoncus in nunc sit amet mattis. Integer in ipsum vestibulum, molestie arcu ac, efficitur tellus. Phasellus id vulputate erat.</p>
        					<p>Vivamus in tempor eros. Phasellus rhoncus in nunc sit amet mattis. Integer in ipsum vestibulum, molestie arcu ac, efficitur tellus. Phasellus id vulputate erat.</p>

        				</div>
        				<div class="tab-pane" id="des-3">
        					<p>Vivamus in tempor eros. Phasellus rhoncus in nunc sit amet mattis. Integer in ipsum vestibulum, molestie arcu ac, efficitur tellus. Phasellus id vulputate erat.</p>
        					<p>Vivamus in tempor eros. Phasellus rhoncus in nunc sit amet mattis. Integer in ipsum vestibulum, molestie arcu ac, efficitur tellus. Phasellus id vulputate erat.</p>
        					<p>Vivamus in tempor eros. Phasellus rhoncus in nunc sit amet mattis. Integer in ipsum vestibulum, molestie arcu ac, efficitur tellus. Phasellus id vulputate erat.</p>
        					<p>Vivamus in tempor eros. Phasellus rhoncus in nunc sit amet mattis. Integer in ipsum vestibulum, molestie arcu ac, efficitur tellus. Phasellus id vulputate erat.</p>
        					<p>Vivamus in tempor eros. Phasellus rhoncus in nunc sit amet mattis. Integer in ipsum vestibulum, molestie arcu ac, efficitur tellus. Phasellus id vulputate erat.</p>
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
		props : ['currency','product'],
		mixins : [Mixin],
		data(){

			return {

				url : base_url,

				cart : {

					'qty'           : 1,

				}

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


<style scoped="">
.discount-price{
	text-decoration: line-through;
}

.num {

	display: inline;
}
</style>