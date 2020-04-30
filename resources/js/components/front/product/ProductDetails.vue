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
										<a v-for="(value,index) in product.multiple_image" :key="index" href="#" class="elevatezoom-gallery" :data-image="value.image" :data-zoom-image="value.image">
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
                            <div style="margin-bottom:20px" class="short-des" v-if="product.product_description">
                                <div v-if="!readMoreActive && product.product_description.length > 199">
                            	<div  v-html="product.product_description.slice(0, 200)">
                                    </div>
                                    <a class="more-less theme-color" v-if="!readMoreActive" @click.prevent="activateReadMore" href="">...Read more</a>
                                </div>
                                <div  v-else>
                                    <div v-html="product.product_description">
                                    </div>
                                    <a class="more-less theme-color" v-if="readMoreActive" @click.prevent="activateLessText" href="">---Less text</a>
                               </div>
                             
                            </div>

                              <div class="cart-product-quantity" v-if="havingProduct">
                                <div class="quantity">
                                  <input
                                   title="Remove one" @click="updateCart(havingProduct.rowId,'decrement')"
                                    type="button"
                                    value="-"
                                    class="minus theme-background">
                                  <strong class="qty_text">{{ havingProduct.qty }}  in bag</strong>
                                  <input title="Add one more" @click="updateCart(havingProduct.rowId,'increment')"
                                   type="button" 
                                   value="+" 
                                   class="plus theme-background">
                                </div>
                              </div>

                            <span class="button-wrapper" v-else>
                            	<a @click.prevent="addToCart(product.id,
                            		product.product_name,
                            		product.quantity_unit,
                            		cart.qty,
                            		product.current_quantity,
                            		product.discount_status == 1 && product.discount_amount > 0 ? product.selling_price - product.discount_amount : product.selling_price,
                            		product.feature_image,product.discount_status == 1 && product.discount_amount > 0 ? product.discount_amount : 0)" class="button btn-cart" href="">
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
                            <div class="follow mt10">
                            	<span>share:</span>
                            	<a class="entry bg-primary text-white" :href="'https://www.facebook.com/sharer/sharer.php?u='+url+'product/'+product.id+'/'+product.product_slug">
                              <i class='lni lni-facebook-filled'></i>
                              </a>
                            	<a class="entry bg-info text-white" :href="'https://twitter.com/intent/tweet?text='+url+'product/'+product.id+'/'+product.product_slug"
                              data-size="large">
                              <i class='lni lni-twitter-filled'></i>
                            </a>
                            	<!-- <a class="entry" href="#"><i class='lni lni-linkedin-original'></i></a>
                            	<a class="entry" href="#"><i class='lni lni-pinterest'></i></a> -->
                            </div>
                        </div>
                    </div>
                    <!-- product details end-->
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

					'qty' : 1,

				},

                readMoreActive : false

			}

		},

        computed : {

        havingProduct(){
          return this.$store.getters.productWithId(this.product.id); 
        }
        },

		methods : {
          addToCart(id,product_name,qty_unit,qty,current_qty,price,product_image,discount)
          {

            axios.post(base_url+'add-to-cart',{
              'id'            : id,
              'product_name'  : product_name,
              'qty_unit'      : qty_unit,
              'qty'           : 1,
              'current_qty'   : current_qty,
              'price'         : price,
              'product_image' : product_image,
              'discount'      : discount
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


        },

    updateCart(id,status)
    {
      axios.get(base_url+'cart/update/'+id+'/'+status)
           .then(response => {
            
            if(response.data.status === 'success'){
             this.$store.dispatch("getCart");
            }
            else
            {
              this.successMessage(response.data);
            }

           })
    },

        activateReadMore(){
            this.readMoreActive = true
        },

        activateLessText(){
            this.readMoreActive = false
        },

    },


}   
</script>


<style scoped="">
.discount-price{
	text-decoration: line-through;
}

.num {

	display: inline;
}
.qty_text
{

float: left;
/*width: 34px;*/
height: 40px;
line-height: 40px;
border: none;
background-color: transparent;
text-align: center;
padding: 0px 10px 0px 10px;
margin: 0px;
font-size: 15px;

}
</style>