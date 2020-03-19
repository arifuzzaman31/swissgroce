<template>
	<div class="container">
	          <div class="row category mt50">
	          	<div class="col-md-12">
                    <div class="title text-center">
                        <h4>Our Product Categories</h4>
                    </div>	          		
	          	</div>

                </div>
               <div class="row category" v-if="!isLoading">
               	
               
                    <!-- end service 1-->
                    <div class="col-lg-4 col-sm-6" v-for="(value,index) in categories" :key="index">
                    	<a :href="url+'product/category/'+value.id+'/'+value.category_slug">
                        <div class="box">
                            <div class="content">
                                
                                    <img v-lazy="value.image" alt="icon" class="img-fluid">
                                    <h3>{{ value.category_name }}</h3>
                                
                            </div>
                        </div>
                        </a>
                    </div>

                    <!-- end service 1-->
<!--                     <div class="read-more text-center">
                        <a href="#" class="button"> View All Cagegory <i class="lni-arrow-right"></i></a>
                    </div> -->

            </div>

            <div class="row" v-else>
                <div class="col-md-12 text-center">
                    <img :src="url+'images/loading.gif'">
                </div>            	
            </div>

            </div>
</template>

<script>
	import {EventBus} from  '../../../vue-assets';
	import Mixin from  '../../../mixin';

	export default {
      
      data()
      {
      	return {
            
            categories : [],
            isLoading : false,
            url : base_url,

      	}
      },

      mounted()
      {

      	this.getCategoryList();

      },

      methods : {
       
       getCategoryList(){
       this.isLoading = true;
       axios.get(base_url+'category-list')
            .then(response => {

              this.categories = response.data.data;
              this.isLoading = false;

            })

       }

      }

	}
</script>