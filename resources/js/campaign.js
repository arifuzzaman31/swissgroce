require('./vue-assets');
Vue.component('create-campaign', require('./components/admin/offers/campaign/CreateCampaign.vue').default);
Vue.component('view-campaign', require('./components/admin/offers/campaign/ViewCampaign.vue').default);

import VueLazyload from 'vue-lazyload';
 
Vue.use(VueLazyload,{

 loading: base_url+'images/loading.gif',

});

var app = new Vue({

    el: '#wrapper'
});


