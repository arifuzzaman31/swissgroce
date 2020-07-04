require('./vue-assets');
Vue.component('seo-setting', require('./components/admin/setting/seo/SeoSetting.vue').default);
Vue.component('shop-setting', require('./components/admin/setting/shop/ShopSetting.vue').default);


var app = new Vue({

    el: '#wrapper'
});


