<template>
<div class="row">
	<img :src="url+'images/terms2.webp'" class="img-fluid">
	<div class="wrapper wrapper-content  animated fadeInRight article" v-if="!isLoading">
        <div class="row justify-content-md-center">
            <div class="col-lg-10">
                <div class="ibox">
                    <div class="ibox-content">
                        <div class="text-center" style="margin: 10px 0 40px 0px;">
                            <span class="text-muted"><i class="fa fa-clock-o"></i>{{ pagedata.created_at.slice(0,10) }}</span>
                            <h1>
                                {{ pagedata.title }}
                            </h1>
                        </div>
                        <p v-html="pagedata.description" style="text-align: justify;">
                            {{ pagedata.description }}
                        </p>
                    </div>
                </div>
            </div>
        </div>
    </div>
    <div class="col-md-12 text-center" v-else>
        <img :src="url+'images/loading.gif'">
    </div>
 </div>
</template>

<script>
	import {EventBus} from  '../../../vue-assets';
	import Mixin from  '../../../mixin';
	export default {
		props : ['pagedata'],
    	mixins : [Mixin],

    	data(){
    		return {
    			url : base_url,
    			isLoading : false,
    		}
    	}
	}
</script>