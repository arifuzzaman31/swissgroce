      <template>
       <div class="container">
        <div class="row">
         <div class="col-md-12 offers">
          <div class="title text-center">
           <h4>Hot Deal</h4>
         </div>
       </div>
      </div>
      <carousel :class="'offers'"
      :navigationEnabled="true"
      :perPageCustom="[[0, 2],[985, 3],[1200,4]]"
      :autoplay="true"
      :autoplayHoverPause="true"
      :autoplayTimeout="2000"
      >
      <slide  :class="'col-12'" v-for="value in hotProducts" :key="value.id">
        <single-product :currency="currency" :product="value">  
        </single-product>
      </slide>
      </carousel>
      </div>
      </template>

      <script>
      	import {EventBus} from  '../../../vue-assets';
      	import Mixin from  '../../../mixin';
        import SingleProduct from './SingleProduct';;
        import { Carousel, Slide } from 'vue-carousel';

        export default {
          props : ['currency'],
          mixins : [Mixin],
          components : {
           'single-product' : SingleProduct,
           Carousel,
           Slide
         },    
         data(){

           return {

            hotProducts : [],
            url : base_url,
            page: 1,
            lastPage: 0,

          }

        },

        mounted()
        {
         this.getDeals();
       },

       methods : {

        fetchProduct: function() {
          // will pull last 20 hod deal item 
          return axios.get(base_url+'hot-deal');

        },

        getDeals()
        {
          this.fetchProduct()
          .then(response => {

            this.hotProducts = response.data.data;

          })
          .catch(e => console.log(e))
        },



      }
      }	
      </script>