<template>
    <div>
        <!-- Button trigger modal -->
<!-- <button type="button" class="btn btn-primary" data-toggle="modal" data-target="#exampleModal">
  Launch demo modal
</button> -->

<!-- Modal -->
<div class="modal fade" id="myModal" tabindex="-1" role="dialog" aria-labelledby="exampleModalLabel" aria-hidden="true">
  <div class="modal-dialog" role="document" >
    <div class="modal-content">
      <div class="modal-header">
        <h5 class="modal-title" id="exampleModalLabel">Please Chose Color or Size </h5>
        <button type="button" class="close" data-dismiss="modal" aria-label="Close">
          <span aria-hidden="true">&times;</span>
        </button>
      </div>
      <div class="modal-body" v-if="product">
         <!-- color  -->
              <div class="pro-item" v-if="product.product_color.length > 0">
                  <span class="item-name">Color</span> <br>
                <div class="btn-group" data-toggle="buttons">
                <label v-for="clr in product.product_color" data-toggle="tooltip" data-placement="top" :key="clr.id" :title="clr.name +' color'" class="btn btn-success" 
                :style="{'background-color' : clr.color_code,'margin-right':'5px' , 'color': clr.name == 'white' ? 'black' : 'white' }" @click="changeColor(clr)">
                  <input type="radio" name="options" class="my-radio" :value="clr.id"  autocomplete="off"  />
                  <i class="fas fa-check" ></i>
                </label>
              </div>
              <br>
              </div> 

        <!-- color        -->

         <!--size-->
              <div class="pro-item" v-if="product.product_size.length > 0">
                  <span class="item-name">Size</span> <br>
                <div class="btn-group " data-toggle="buttons">
                <label v-for="sz in product.product_size" :key="sz.id" class="btn btn-outline-danger" style="margin-right:5px;" @click="changeSize(sz)">
                  <input type="radio" name="options" class="my-radio" :value="sz.id"  autocomplete="off"  />
                  <i class="fas fa-check" v-if="cart.size_id == sz.id"></i> {{ sz.name }}
                </label>
              </div>
              <br>
              </div> 
        <!--size-->
      </div>
      <div class="modal-footer">
        <button type="button" class="btn btn-secondary" data-dismiss="modal">Close</button>
        <button type="button" class="btn text-white theme-background">Add To Cart</button>
      </div>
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
    data(){
     return {
         product: {},
         
      cart: {
        qty: 1,
        size_id:    '', 
        size_name:  '', 
        color_id:   '',
        color_name: '',
        color_code: ''
       
      },

     }
    },
    mounted()
    {
     var jq = $;   
     var _this = this;
     EventBus.$on('open-size-modal',function(product){
       jq('#myModal').modal('show');
       _this.product = product;
     });
     
    }
}
</script>