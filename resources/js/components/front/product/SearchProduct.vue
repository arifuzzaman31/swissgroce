<template>
 <div class="container" id="searchItem" >
  <div class="row">
   <div class="col-md-12 offers">
    <div class="title text-center" v-if="searchProducts.length > 0">
     <h4>Search Result</h4>
   </div>
 </div>
</div>
<div class="row offers">

  <div class="col-lg-3 col-sm-6" v-for="value in searchProducts" :key="value.id">
   <single-product :currency="currency" :product="value">  
   </single-product>
 </div>
  <infinite-loading spinner="bubbles" :identifier="infiniteId" @infinite="infiniteHandler">
      <span class="text-red text-center" slot="no-more"></span>
      <span class="text-red text-center" slot="no-result">no more</span>
  </infinite-loading>
</div>
<!-- 
<div class="row" v-else>
  <div class="col-md-12 text-center">
    <img :src="url+'images/loading.gif'">
  </div>            	
</div> -->

<!-- <pagination v-if="searchProducts.meta" :pageData="searchProducts.meta"></pagination> -->

</div>
</template>

<script>
	import {EventBus} from  '../../../vue-assets';
	import Mixin from  '../../../mixin';
  import SingleProduct from './SingleProduct';
  import Pagination from  '../../admin/pagination/Pagination';

  import InfiniteLoading from 'vue-infinite-loading';

  export default {
    props : ['currency'],
    mixins : [Mixin],
    components : {
     'single-product' : SingleProduct,
     'pagination'     : Pagination,
    },
    data(){

     return {

      url : base_url,
      searchProducts : [],
      page : 1,
      keyword : '',
      infiniteId: +new Date(),

    }

  },

  mounted()
  {
    var _this = this;
    EventBus.$on('scrol-to-result',function(keyword){
      _this.keyword = keyword;
      _this.chnageType();
    var elmnt = document.getElementById("searchItem");
     elmnt.scrollIntoView();
    });

  },

methods : {
  
        fetchProduct: function() {
      
        return axios.get(base_url+'search-product?page='+this.page+'&keyword='+this.keyword);
      },
      
      infiniteHandler: function($state) {
          setTimeout(function () {
            this.fetchProduct()
                .then(response => {
                    if (response.data.data.length > 0) {
                      this.lastPage = response.data.meta.last_page;
                        this.searchProducts.push(...response.data.data);
                  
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
      },
     

     initialData()
     {
       if(this.keyword != '' && this.keyword != ' ')
       {
          this.fetchProduct()
          .then(response => {
            if (response.data.data.length > 0) {
              this.searchProducts = response.data.data;
              this.page += 1;
            }
          })
          .catch(e => console.log(e))

       }
       else{
         this.searchProducts = [];
       }

     },
      chnageType()
      {
        this.page = 1;
        this.searchProducts = [];
        this.infiniteId += 1;
        this.initialData();
      }

}
}	
</script>