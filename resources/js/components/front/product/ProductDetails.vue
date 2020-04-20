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
                            	<p><span v-if="!readMoreActive && product.product_description.length > 199">{{ product.product_description.slice(0, 200) | strippedContent}}
                                    <a class="text-info" v-if="!readMoreActive" @click="activateReadMore" href="#">...Read more</a></span>

                                    <span v-else>{{ product.product_description | strippedContent}}
                                    <a class="text-info" v-if="readMoreActive" @click="activateLessText" href="#">---Less text</a></span>
                                </p>
                            </div>

                            
                              <div class="cart-product-quantity" v-if="havingProduct">
                                <div class="quantity">
                                  <input title="Remove one" @click="updateCart(havingProduct.rowId,'decrement')"  type="button" value="-" class="minus">
                                  <span class="qty_text">{{ havingProduct.qty }} item in cart</span>
                                  <input title="Add one more" @click="updateCart(havingProduct.rowId,'increment')" type="button" value="+" class="plus">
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

        <section class="tabs-details mt50 mb30 ">
         <div class="container">
             <div class="row">
                 <div class="col-lg-12  col-sm-12">
                     <div class="tabs bg-white bg-shadow">
                         <ul class="nav nav-tabs" role="tablist">
                             <li class="nav-item">
                                 <a class="nav-link active" id="description-info-tab" data-toggle="tab" href="#description-info" role="tab" aria-controls="description-info" aria-selected="false">Description</a>
                             </li>
                             <li class="nav-item">
                                 <a class="nav-link" id="specification-tab" data-toggle="tab" href="#specification" role="tab" aria-controls="specification" aria-selected="false">Specification</a>
                             </li>
                             <li class="nav-item">
                                 <a class="nav-link" id="Reviews-tab" data-toggle="tab" href="#Reviews" role="tab" aria-controls="Reviews" aria-selected="false">Reviews</a>
                             </li>
                         </ul>


                         <div class="tab-content shop-info-tab">
                             <!--  start description-->
                             <div class="tab-pane fade active show" id="description-info" role="tabpanel" aria-labelledby="description-info-tab">
                                 <div class="description-t p10">
                                     <p>Vivamus in tempor eros. Phasellus rhoncus in nunc sit amet mattis. Integer in ipsum vestibulum, molestie arcu ac, efficitur tellus. Phasellus id vulputate erat.
                                     Vivamus in tempor eros. Phasellus rhoncus in nunc sit amet mattis. Integer in ipsum vestibulum, molestie arcu ac, efficitur tellus. Phasellus id vulputate erat.</p>
                                     <br>
                                     <ul>
                                         <li>Size: 85mm×85×32mm</li>
                                         <li> Weight: 0.3kg</li>
                                         <li>Packing box size: 141mm×103×47mm</li>
                                         <li> Panel: Tempered Crystal Glass</li>
                                         <li> Bottom Materials: Retardant PC</li>
                                         <li> Rated voltage: AC 100-250V 50/60Hz</li>
                                         <li> Rated current/Max Current: 3A/10A</li>
                                         <li> Rated Load: 200W</li>
                                         <li> Load type: Incandescent lamp, energy saving lamp, fluorescent</li>
                                         <li> Wireless Wi-Fi standard: 802.11b/g/n</li>
                                         <li> Wireless Wi-Fi Security: WEP/WPA/WPA2( AES-TKIP-Personal)</li>
                                         <li> Wi-Fi performance Transmission power: +20dBm,11Mbps(CCK)</li>
                                         <li> Wi-Fi performance Receiver sensitivity: -89dBm,11Mbps(CCK)W</li>
                                         <li> Standby Current: 0.001A</li>
                                         <li> Standby power: 0.25W</li>
                                         <li> Operating temperature: -25 degree to +60 degree</li>
                                         <li> Relative humidity:95%</li>
                                     </ul>
                                 </div>
                             </div> <!-- end description-->
                             <!--  start specification-->
                             <div class="tab-pane fade" id="specification" role="tabpanel" aria-labelledby="specification-tab">

                                 <div class="table-responsive p10">
                                     <span><b>specification :</b>specification</span>
                                     <table class="table table-bordered mt10">
                                         <tbody>
                                             <tr>
                                                 <td>Size</td>
                                                 <td>85mm×85×32mm</td>
                                             </tr>
                                             <tr>
                                                 <td> Weight: </td>
                                                 <td>0.3kg</td>
                                             </tr>
                                             <tr>
                                                 <td>Packing box size:</td>
                                                 <td>141mm×103×47mm</td>
                                             </tr>
                                             <tr>
                                                 <td>Panel:</td>
                                                 <td>Tempered Crystal Glass</td>
                                             </tr>
                                             <tr>
                                                 <td> Bottom Materials:</td>
                                                 <td> Retardant PC</td>
                                             </tr>
                                             <tr>
                                                 <td>Panel:</td>
                                                 <td>Tempered Crystal Glass</td>
                                             </tr>
                                             <tr>
                                                 <td>Rated voltage:</td>
                                                 <td>AC 100-250V 50/60Hz</td>
                                             </tr>
                                             <tr>
                                                 <td>Rated current/Max Current:</td>
                                                 <td>3A/10A</td>
                                             </tr>
                                             <tr>
                                                 <td>Rated Load:</td>
                                                 <td>200W</td>
                                             </tr>
                                         </tbody>
                                     </table>
                                 </div>
                             </div>
                             <!--  end specification-->
                             <!--  start Reviews-->
                             <div class="tab-pane fade" id="Reviews" role="tabpanel" aria-labelledby="Reviews-tab">
                                 <div class="p10">
                                     <div class="comments">
                                         <h5 class="product-tab-title">2 Review <span></span></h5>
                                         <ul class="comment-list mt-4">
                                             <li>
                                                 <div class="comment-img">
                                                     <img src="assets/image/user/user1.jpg" class="img-fluid" alt="user1">
                                                 </div>
                                                 <div class="comment-block">
                                                     <div class="rating-wrap">
                                                         <div class="rating">
                                                             <span data-value="1"><i class="lni lni-star-filled"></i></span>
                                                             <span data-value="2"><i class="lni lni-star-filled"></i></span>
                                                             <span data-value="3"><i class="lni lni-star-filled"></i></span>
                                                             <span data-value="4"><i class="lni lni-star-filled"></i></span>
                                                             <span data-value="5"><i class="lni lni-star"></i></span>
                                                         </div>
                                                     </div>
                                                     <p class="customer-meta">
                                                         <span class="review-author">sayeed jony</span>
                                                         <span class="comment-date">March 28, 2020</span>
                                                     </p>
                                                     <div class="description">
                                                         <p>Lorem Ipsumin gravida nibh vel velit auctor aliquet. Aenean sollicitudin, lorem quis bibendum auctor, nisi elit consequat ipsum, nec sagittis sem nibh id elit. Duis sed odio sit amet nibh vulputate</p>
                                                     </div>
                                                 </div>
                                             </li>
                                             <li>
                                                 <div class="comment-img">
                                                     <img src="assets/image/user/user2.jpg" class="img-fluid" alt="user1">
                                                 </div>
                                                 <div class="comment-block">
                                                     <div class="rating-wrap">
                                                         <div class="rating">
                                                             <span data-value="1"><i class="lni lni-star-filled"></i></span>
                                                             <span data-value="2"><i class="lni lni-star-filled"></i></span>
                                                             <span data-value="3"><i class="lni lni-star-filled"></i></span>
                                                             <span data-value="4"><i class="lni lni-star-filled"></i></span>
                                                             <span data-value="5"><i class="lni lni-star"></i></span>
                                                         </div>
                                                     </div>
                                                     <p class="customer-meta">
                                                         <span class="review-author">sayeed jony</span>
                                                         <span class="comment-date">June 17, 2018</span>
                                                     </p>
                                                     <div class="description">
                                                         <p>It is a long established fact that a reader will be distracted by the readable content of a page when looking at its layout. The point of using Lorem Ipsum is that it has a more-or-less normal distribution of letters</p>
                                                     </div>
                                                 </div>
                                             </li>
                                         </ul>
                                     </div>
                                     <div class="review-form field-form p30">
                                         <h5>Add a review</h5>
                                         <form class="row mt-3">
                                             <div class="form-group col-12">
                                                 <div class="star-rating">
                                                     <span data-value="1"><i class="lni lni-star"></i></span>
                                                     <span data-value="2"><i class="lni lni-star"></i></span>
                                                     <span data-value="3"><i class="lni lni-star"></i></span>
                                                     <span data-value="4"><i class="lni lni-star"></i></span>
                                                     <span data-value="5"><i class="lni lni-star"></i></span>

                                                 </div>
                                             </div>
                                             <div class="form-group col-12">
                                                 <textarea required="required" placeholder="Your review *" class="form-control" name="message" rows="4"></textarea>
                                             </div>
                                             <div class="form-group col-md-6">
                                                 <input required="required" placeholder="Enter Name *" class="form-control" name="name" type="text">
                                             </div>
                                             <div class="form-group col-md-6">
                                                 <input required="required" placeholder="Enter Email *" class="form-control" name="email" type="email">
                                             </div>

                                             <div class="form-group col-12">
                                                 <button type="submit" class="btn commbtn " name="submit" value="Submit">Submit Review</button>
                                             </div>
                                         </form>
                                     </div>
                                 </div>
                             </div>
                             <!--  end Reviews-->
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
height: 30px;
border: none;
background-color: transparent;
text-align: center;
padding: 0px 10px 0px 10px;
margin: 0px;
font-size: 15px;

}
</style>