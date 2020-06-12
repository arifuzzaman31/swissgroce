<template>
    <div id="modal-bulk" class="modal fade" >
        <div class="modal-dialog">
            <div class="modal-content">
                <div class="modal-header ">
                    <h3 class="m-t-none m-b">Upload</h3>
                    <button class="btn btn-default text-right" data-dismiss="modal">X</button>
                </div>
                <div class="modal-body">
                    <div class="row justify-content-right">
                        <div class="col-md-12" v-if="validation_error" style="margin-top: 20px">
                            <div class="form-group">
                                <div>
                                    <ul>
                                        <li class="text-danger" v-for="error in validation_error">{{ error[0] }}</li>
                                    </ul>
                                </div>
                            </div>
                        </div>
                    </div>
                    <div class="row">
                        <div class="col-md-12">
                        <form @submit.prevent="uploadExcel()" role="form">
                            <div class="form-group">
                                <p>Download format and product list by filtering in <a :href="url+'admin/stock-report'">stock list report </a> <br> you will find a button download sample product list</p> <br>
                                <span class="btn btn-primary btn-file"><span class="fileinput-new"><i class="fa fa-file-excel-o"></i> Chose Excel</span>
                                <input type="file" id="file" ref="file" v-on:change="handleFileUpload()"/></span>

                                <!-- <div class="fileinput fileinput-new" data-provides="fileinput">
                                    <span class="btn btn-block btn-primary btn-file"><span class="fileinput-new"><i class="fa fa-camera"></i> Chose File</span>
                                    <span class="fileinput-exists">Change File</span><input id="excel-file" type="file" name="excel_file" @change="uploadFieldChange"/></span>
                                </div> -->

                            </div>
                            <button type="submit" class="btn btn-info"><i class="fa fa-upload" aria-hidden="true"></i> {{ button_name }}</button>
                        </form>
                    </div>
                    </div>
                </div>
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
                file : '',
                attachment : '',
                upload_size : 0,
                url : base_url,
                button_name : "Upload",
                validation_error : null,
            }

        },

        methods : {

            // This function will be called every time you add a file
            uploadFieldChange(e) {

                var files = e.target.files;
                // if (!files.length)
                //     return;
                
                // this.attachment.push(files[0]);
                console.log(files[0].name);
                // Reset the form to avoid copying these files multiple times into this.attachments
                // document.getElementById("excel-file").value = files[0].name;
            },

            // handleFileUpload(){
            //     this.file = this.$refs.file.files[0];
            // },

            uploadExcel(){
                 this.button_name = "Uploading...";
                let formData = new FormData();
                formData.append('file', this.file);
                axios.post(base_url+'admin/import',
                  formData,
                  {
                    headers : {
                        'Content-Type': 'multipart/form-data'
                    }
                  }
                ).then(response => {
                    if(response.data.status === 'success'){
                        console.log(response.data);
                        this.successMessage(response.data);
                        $('#modal-bulk').modal('hide');
                        EventBus.$emit('product-created');
                        this.button_name = "Upload";
                    }
                   else
                    {
                      this.successMessage(response.data);   
                      this.button_name = "Upload";
                    }                           
                    this.data = new FormData();
                })
                .catch(err => {
                        if (err.response.status == 422) 
                        {
                            this.validation_error = err.response.data.errors;
    
                            this.validationError();
    
                            this.file = new FormData()
    
                            this.button_name = "Upload";
                        } 
                        else 
                        {
                            this.successMessage(err);
                            // this.isloading = false;
                            this.button_name = "Upload";
                            this.file = new FormData();
                        }
                    }
                );
            },
        }

    }

</script>