require('./vue-assets');
Vue.component('shipping-setting', require('./components/admin/setting/shipping/shippingSetting.vue').default);

var app = new Vue({

    el: '#wrapper'
});