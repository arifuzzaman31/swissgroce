<template>
	<div id="modal-form" class="modal fade" >
		<div class="modal-dialog modal-custom">
			<div class="modal-content">
				<div class="modal-header ">
					<h3 class="m-t-none m-b">Add Coupon for Customer</h3>
					<button class="btn btn-default text-right" data-dismiss="modal">X</button>
				</div>
				<div class="modal-body">
					<div class="ibox animated fadeInRightBig">
						<div class="ibox-content">
							<div class="row">
								<div class="col-sm-3 m-b-xs">
									<multiselect
									v-model="form.coupon_code"
									deselect-label
									track-by="id"
									label="coupon_code"
									:searchable="true" 
									open-direction="bottom"
									placeholder="Select Coupon"
									:options="coupons"
									:disabled="false"
									@input="setDate()"
									></multiselect>
								</div>
								<div class="col-sm-3 m-b-xs">
									<multiselect
									v-model="getdata.user"
									deselect-label
									track-by="id"
									label="name"
									:searchable="true" 
									open-direction="bottom"
									placeholder="Filter By Customer"
									:options="users"
									:disabled="false"
									:multiple="true"
									></multiselect>
								</div>
								<div class="col-sm-3 m-b-xs">
									<multiselect
									v-model="getdata.location"
									deselect-label
									track-by="id"
									label="city"
									:searchable="true" 
									open-direction="bottom"
									placeholder="Filter By Location"
									:options="locations"
									:disabled="false"
									:multiple="true"
									></multiselect>
								</div>
							<div class="col-sm-3 m-b-xs">
								<v2-datepicker lang="en" style="padding-top:3px" format="yyyy-MM-DD" v-model="form.valid_date" :picker-options="pickerOptions2"></v2-datepicker>
							</div>

							<div class="col-sm-2 m-b-xs">
								<button class="btn btn-primary" @click="setCustomer()">Filter</button>
								<button class="btn btn-primary" @click="clearFilter()">Clear Filter</button>
							</div>
						</div>
						<div class="ibox-content">
							<div class="row" style="margin-top: 15px;" v-if="!isLoading">
								<div class="table-responsive text-center">
									<table class="table table-striped">
										<thead>
										<tr>
											<th><input type="checkbox" > Check All</th>
											<th>ID</th>
											<th>Name</th>
											<th>Location </th>
											<th>Phone</th>
										</tr>
										</thead>
										<tbody>
										<tr v-for="value in customers" :key="value.id">
											<td><input type="checkbox" :value="value.id"></td>
											<td>{{ value.id }}</td>
											<td>{{ value.name }}</td>
											<td>{{ value.location_id }}</td>
											<td>{{ value.phone }}</td>
										</tr>
										</tbody>
									</table>
								</div>   
							</div>

							<div class="col-md-12 text-center" v-else>
								<img :src="url+'images/loading.gif'">
							</div>
						</div>
						</div>
					</div>

				</div>
			</div>
		</div>
	</div>
</template>

<script>
	
	import {EventBus} from  '../../../../vue-assets';
	import Mixin from  '../../../../mixin';
	import Multiselect from 'vue-multiselect'

	export default {
		props : ['users','coupons','locations'],
		mixins : [Mixin],
		components : {
			Multiselect
		},


		data(){

			return {

				form : {
					location : [],
					user : [],
					coupon_code : '',   
                    valid_date : '',
					status : 1,
				},
				customers : [],
				getdata : {
					location : [],
					user : [],
				},
				pickerOptions2: {
                shortcuts: [{
                    text: 'Today',
                    onClick (picker) {
                        picker.$emit('pick', new Date());
                    }
                }, {
                    text: 'Yesterday',
                    onClick (picker) {
                        const date = new Date();
                        date.setTime(date.getTime() - 3600 * 1000 * 24);
                        picker.$emit('pick', date);
                    }
                }, {
                    text: 'A week ago',
                    onClick (picker) {
                        const date = new Date();
                        date.setTime(date.getTime() - 3600 * 1000 * 24 * 7);
                        picker.$emit('pick', date);
                    }
                }]
            },

				button_name : "Save",
				validation_error : null, 
				isLoading: false,
				url : base_url
			}

		},


		methods : {

            save(){
				console.log(this.users)
				

            	// this.button_name = "Saving...";
            	// axios.post(base_url+'admin/send-coupon',this.form)
            	// .then(response => {
            	// 	if(response.data.status === 'success'){
            	// 		$('#modal-form').modal('hide');
            	// 		this.resetForm();
            	// 		EventBus.$emit('customer-coupon-created');
            	// 		this.successMessage(response.data);
            	// 		this.button_name = "Save";
				// 	}
				//    else
				//    {
				// 	  this.successMessage(response.data);	
				// 	  this.button_name = "Save";
				// 	}

            	// })
            	// .catch(err => {

            	// 	if (err.response.status == 422) 
            	// 	{

            	// 		this.validation_error = err.response.data.errors;

                //         this.validationError();

            	// 		this.button_name = "Save";
            	// 	} 
            	// 	else 
            	// 	{

            	// 		this.successMessage(err);
                        
				// 		// this.isloading = false;
				// 		this.button_name = "Save";
				// 	}
				// })

			},

			setCustomer(){
				// console.log(this.location.map(data => data.id))
				// console.log(this.getdata)
				const locations = this.getdata.location.map(data => data.id)
				// this.customers = this.users.filter(result => result.location_id === 3)
				const users = this.getdata.user.map(data => data.id)

				// console.log(this.customers)
				axios.post(base_url+'admin/get-customer-for-coupon',{'user' : users, 'location' : locations})
				.then(response => {
						// console.log(response.data.user)
						// console.log(response.data.location)
						
						this.customers = [...new Set(response.data.user[0].concat(response.data.location[0]))]
						console.log(this.customers)
					})
				.catch(error => {
					console.log(error)
				})
				.finally({
					
				})
			},
			
			setDate(){
				// console.log();
				this.form.valid_date = this.form.coupon_code.valid_date
			},

            resetForm(){

            	this.form = {

					coupon_code : '',  
                    valid_date : '',
					status : 1,

				};
				this.validation_error = null;
				this.isLoading = false;

            },

        },

        watch : {

        }

    }

</script>

<style scoped="">
.modal-custom {

	max-width: 90% !important;

}

@media screen and (max-width: 573px)
{


	.modal-custom {

		max-width: 100% !important;
		background-color: #000 !important;
	}



}
</style>