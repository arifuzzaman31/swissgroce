<template>
 <div class="container" id="searchItem" >
  <div class="row">
   <div class="col-md-12 offers">
    <div class="title text-center" v-if="searchProducts.data">
     <h4>Search Result</h4>
   </div>
 </div>
</div>
<div class="row offers" v-if="!isLoading">

  <div class="col-lg-3 col-sm-6" v-for="value in searchProducts.data" :key="value.id">
   <single-product :currency="currency" :product="value">  
   </single-product>
 </div>

</div>

<div class="row" v-else>
  <div class="col-md-12 text-center">
    <img :src="url+'images/loading.gif'">
  </div>            	
</div>

<!-- <pagination v-if="searchProducts.meta" :pageData="searchProducts.meta"></pagination> -->

</div>
</template>

<script>
	import {EventBus} from  '../../../vue-assets';
	import Mixin from  '../../../mixin';
  import SingleProduct from './SingleProduct';
  import Pagination from  '../../admin/pagination/Pagination';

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

    }

  },

  mounted()
  {

    EventBus.$on('scrol-to-result',function(){
    var elmnt = document.getElementById("searchItem");
     elmnt.scrollIntoView();
    });

  },

  computed : {

   searchProducts(){
    return this.$store.getters.searchProducts
  },         
  isLoading(){
    return this.$store.getters.searchLoading
  }


},

methods : {


}
}	
</script>