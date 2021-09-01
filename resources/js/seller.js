require('./vue-assets');
Vue.component('view-pending-seller', require('./components/admin/seller/ViewPendingSeller.vue').default);
Vue.component('view-seller', require('./components/admin/seller/ViewSeller.vue').default);


var app = new Vue({

    el: '#wrapper'
});


