<template>
<div class="wrapper wrapper-content">
    <div class="row" v-if="!isLoading">

        <div class="col-lg-3 tooltip-demo">
            <a :href="url+'admin/category'" data-toggle="tooltip" data-placement="top" title="Manage Category">
                <div class="widget lazur-bg p-lg text-center">
                    <div class="m-b-md">
                        <i class="fa fa-gift fa-4x"></i>
                        <h1 class="m-xs">{{ counter.category }}</h1>
                        <h3 class="font-bold no-margins">
                            Category
                        </h3>
                    </div>
                </div>
            </a>
        </div>
        <div class="col-lg-3 tooltip-demo">

            <a :href="url+'admin/sub-category'" data-toggle="tooltip" data-placement="bottom" title="Manage Sub Category">

                <div class="widget lazur-bg p-lg text-center">
                    <div class="m-b-md">
                        <i class="fa fa-sitemap fa-4x"></i>
                        <h1 class="m-xs">{{ counter.subcategory }}</h1>
                        <h3 class="font-bold no-margins">
                            Sub-Category
                        </h3> 
                    </div>
                </div>
            </a>
        </div>
        
        <div class="col-lg-3 tooltip-demo">
            <a :href="url+'admin/product'" data-toggle="tooltip" data-placement="left" title="Manage Product">
                <div class="widget lazur-bg p-lg text-center">
                    <div class="m-b-md">
                        <i class="fa fa-shopping-basket fa-4x"></i>
                        <h1 class="m-xs">{{ counter.product }}</h1>
                        <h3 class="font-bold no-margins">
                            Product
                        </h3>
                    </div>
                </div>
            </a>
        </div>

        <div class="col-lg-3 tooltip-demo">
            <a :href="url+'admin/stock-report'" data-toggle="tooltip" data-placement="right" title="Show Stock">
                <div class="widget lazur-bg p-lg text-center">
                    <div class="m-b-md">
                        <i class="fa fa-superpowers fa-4x"></i>
                        <h1 class="m-xs">{{ counter.stock }}</h1>
                        <h3 class="font-bold no-margins">
                            Current Stock
                        </h3>
                    </div>
                </div>
            </a>
        </div>
        
        <div class="col-lg-3 tooltip-demo">
            <a :href="url+'admin/customer'" data-toggle="tooltip" data-placement="bottom" title="Manage Customers">
                <div class="widget lazur-bg p-lg text-center">
                    <div class="m-b-md">
                        <i class="fa fa-group fa-4x"></i>
                        <h1 class="m-xs">{{ counter.customer }}</h1>
                        <h3 class="font-bold no-margins">
                            Customers
                        </h3>
                    </div>
                </div>
            </a>
        </div>
        <div class="col-lg-3 tooltip-demo">
            <a :href="url+'admin/order'" data-toggle="tooltip" data-placement="top" title="Manage Order">
                <div class="widget lazur-bg p-lg text-center">
                    <div class="m-b-md">
                        <i class="fa fa-first-order fa-4x"></i>
                        <h1 class="m-xs">{{ counter.order}}</h1>
                        <h3 class="font-bold no-margins">
                           Total Order
                        </h3>
                    </div>
                </div>
            </a>
        </div>
        <div class="col-lg-3 tooltip-demo">
            <a :href="url+'admin/order'" data-toggle="tooltip" data-placement="top" title="Delivered Order">
                <div class="widget lazur-bg p-lg text-center">
                    <div class="m-b-md">
                        <i class="fa fa-shield fa-4x"></i>
                        <h1 class="m-xs">{{ counter.delivered }}</h1>
                        <h3 class="font-bold no-margins">
                           Delivered Order
                        </h3>
                    </div>
                </div>
            </a>
        </div>
        <div class="col-lg-3 tooltip-demo">
            <a :href="url+'admin/order'" data-toggle="tooltip" data-placement="top" title="Manage Order">
                <div class="widget lazur-bg p-lg text-center">
                    <div class="m-b-md">
                        <i class="fa fa-pied-piper-alt fa-4x"></i>
                        <h1 class="m-xs">{{ counter.ondelivery }}</h1>
                        <h3 class="font-bold no-margins">
                           On Delivery Order
                        </h3>
                    </div>
                </div>
            </a>
        </div>
        <div class="col-lg-3 tooltip-demo">
            <a :href="url+'admin/order'" data-toggle="tooltip" data-placement="top" title="Manage Order">
                <div class="widget lazur-bg p-lg text-center">
                    <div class="m-b-md">
                        <i class="fa fa-paw fa-4x"></i>
                        <h1 class="m-xs">{{ counter.pendingorder }}</h1>
                        <h3 class="font-bold no-margins">
                           Pending Order
                        </h3>
                    </div>
                </div>
            </a>
        </div>
        <div class="col-lg-3 tooltip-demo">
            <a :href="url+'admin/order'" data-toggle="tooltip" data-placement="top" title="Manage Order">
                <div class="widget lazur-bg p-lg text-center">
                    <div class="m-b-md">
                        <i class="fa fa-life-ring fa-4x"></i>
                        <h1 class="m-xs">{{ counter.paidorder }}</h1>
                        <h3 class="font-bold no-margins">
                            Paid Order
                        </h3>
                    </div>
                </div>
            </a>
        </div>
        <div class="col-lg-3 tooltip-demo">
            <a :href="url+'admin/order'" data-toggle="tooltip" data-placement="top" title="Manage Order">
                <div class="widget lazur-bg p-lg text-center">
                    <div class="m-b-md">
                        <i class="fa fa-circle-o-notch fa-4x"></i>
                        <h1 class="m-xs">{{ counter.unpaidorder }}</h1>
                        <h3 class="font-bold no-margins">
                            Unpaid Order
                        </h3>
                    </div>
                </div>
            </a>
        </div>
        <div class="col-lg-3 tooltip-demo">
            <a :href="url+'admin/order'" data-toggle="tooltip" data-placement="top" title="Manage Order">
                <div class="widget lazur-bg p-lg text-center">
                    <div class="m-b-md">
                        <i class="fa fa-refresh fa-4x"></i>
                        <h1 class="m-xs">{{ counter.onprocess }}</h1>
                        <h3 class="font-bold no-margins">
                            On Process Order
                        </h3>
                    </div>
                </div>
            </a>
        </div>
        <div class="col-lg-3 tooltip-demo">
            <a :href="url+'admin/offer'" data-toggle="tooltip" data-placement="right" title="Manage Campaign">
                <div class="widget lazur-bg p-lg text-center">
                    <div class="m-b-md">
                        <i class="fa fa-free-code-camp fa-4x"></i>
                        <h1 class="m-xs">{{ counter.campaign }}</h1>
                        <h3 class="font-bold no-margins">
                            Campaign
                        </h3>
                    </div>
                </div>
            </a>
        </div>
    </div>
    <div class="row" v-else>
        <div class="col-md-12 text-center">
            <img :src="url+'images/loading.gif'">
        </div>
    </div>
</div>
</template>
<script>
import { EventBus } from  '../../../vue-assets';
import Mixin from  '../../../mixin';

export default {
	mixins : [Mixin],
	data(){
		return {
			counter : {
				brand : '',
				category : '',
				product : '',
				order : ''
			},
			url : base_url,
			isLoading : false,
		}
	},
	mounted(){
		this.ListCounter();

	},
    
	methods : {
		ListCounter : function() {
			this.isLoading = true;
			axios.get(base_url+'admin/dashboard/summary')
        		.then(response => {
        			this.counter = response.data;
        			this.isLoading = false;
        	});
		},
	},
}


</script>