require('./vue-assets');

// start vuex

import Vuex from 'vuex'
Vue.use(Vuex)
import storeData from "./store/index"
const store = new Vuex.Store(
    storeData
)

// end vuex 
Vue.component('home-category', require('./components/front/category/HomeCategory.vue').default);
Vue.component('home-offers', require('./components/front/offer/HomeOffer.vue').default);
Vue.component('hot-deal', require('./components/front/product/HotDeal.vue').default);
Vue.component('cart', require('./components/front/cart/Cart.vue').default);





import VueLazyload from 'vue-lazyload';
 
Vue.use(VueLazyload,{

 loading: base_url+'images/loading.gif',

});

var app = new Vue({

    el: '#front-wrapper',
    store
});