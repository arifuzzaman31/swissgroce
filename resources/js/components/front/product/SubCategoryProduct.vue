<template>
	      <div class="container">
	      	<div class="row">
	      		<div class="col-md-12 offers">
	      			<div class="title text-center">
	      				<h4>{{ sub_category.sub_category_name }}</h4>
	      			</div>
	      		</div>
	      	</div>
          <div class="row category-brand">
            <div class="col-lg-12 col-sm-12 ">
              <div class="brands clearfix ">
                <ul class="inline-links">
                  <li><a href="#"><img src="assets/image/brand/sm.png" alt="" class="img-fluid"></a></li>
                  <li><a href="#"><img src="assets/image/brand/aarong.png" alt="" class="img-fluid"></a></li>
                  <li><a href="#"><img src="assets/image/brand/grameen-uniqlo.jpeg" alt="" class="img-fluid"></a></li>
                  <li><a href="#"><img src="assets/image/brand/sm.png" alt="" class="img-fluid"></a></li>
                  <li><a href="#"><img src="assets/image/brand/aarong.png" alt="" class="img-fluid"></a></li>
                  <li><a href="#"><img src="assets/image/brand/grameen-uniqlo.jpeg" alt="" class="img-fluid"></a></li>
                  <li><a href="#"><img src="assets/image/brand/sm.png" alt="" class="img-fluid"></a></li>
                  <li><a href="#"><img src="assets/image/brand/aarong.png" alt="" class="img-fluid"></a></li>
                  <li><a href="#"><img src="assets/image/brand/grameen-uniqlo.jpeg" alt="" class="img-fluid"></a></li>
                </ul>
              </div>
            </div>
          </div>
            <div class="row offers">

                    <div class="col-lg-3 col-sm-6" v-for="(value,index) in subCategoryProducts" :key="index">
   <single-product :currency="currency" :product="value">  
   </single-product>
                    </div>

  <infinite-loading spinner="bubbles" @infinite="infiniteHandler">
      <span class="text-red text-center" slot="no-more"></span>
      <span class="text-red text-center" slot="no-result"></span>
  </infinite-loading>

            </div>
        </div>

</template>

<script>
	import {EventBus} from  '../../../vue-assets';
	import Mixin from  '../../../mixin';
  import SingleProduct from './SingleProduct';
  import InfiniteLoading from 'vue-infinite-loading';

	export default {
	props : ['currency','sub_category'],
    mixins : [Mixin],
    components : {
     'single-product' : SingleProduct,
     'infinite-loading' : InfiniteLoading
    },    
        data(){
           
           return {      
            subCategoryProducts : [],
            page: 1,
            lastPage: 0,
           }

        },

mounted: function() {
      this.fetchProduct()
          .then(response => {
            if (response.data.data.length > 0) {
              this.subCategoryProducts = response.data.data;
              this.page += 1;
            }else{
              console.log('No users found.');
            }
          })
          .catch(e => console.log(e))
    },
    methods: {
      fetchProduct: function() {
      
        return axios.get(base_url+'sub-category-product-list/'+this.sub_category.id+'?page='+this.page);
      },
      
      infiniteHandler: function($state) {
          setTimeout(function () {
            this.fetchProduct()
                .then(response => {
                    if (response.data.data.length > 0) {
                      this.lastPage = response.data.meta.last_page;
                        this.subCategoryProducts.push(...response.data.data);
                  
                      if (this.page === this.lastPage) {
                        this.page = 1;
                        $state.complete();
                      } else {
                        this.page += 1;
                      }
                      $state.loaded();
                    } else {
                      this.page = 1;
                      $state.complete();
                    }
                })
                .catch(e => console.log(e));
            }.bind(this), 1000);
      }
    },


	}	
</script>
