require('./vue-assets');
// Vue.component('create-brand', require('./components/admin/customers/Createcustomer.vue').default);
Vue.component('view-customer', require('./components/admin/customers/ViewCustomer.vue').default);

import VueLazyload from 'vue-lazyload';
import 'v2-datepicker/lib/index.css';   // v2 need to improt css
import V2Datepicker from 'v2-datepicker';
Vue.use(V2Datepicker)

Vue.use(VueLazyload,{

 loading: base_url+'images/loading.gif',

});

var app = new Vue({

    el: '#wrapper'
});


