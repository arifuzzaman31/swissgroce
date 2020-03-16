require('./vue-assets');
Vue.component('create-product', require('./components/admin/product/CreateProduct.vue').default);
Vue.component('view-product', require('./components/admin/product/ViewProduct.vue').default);

import VueLazyload from 'vue-lazyload';
 
Vue.use(VueLazyload,{

 loading: base_url+'images/loading.gif',

});

var app = new Vue({

    el: '#wrapper'
});


