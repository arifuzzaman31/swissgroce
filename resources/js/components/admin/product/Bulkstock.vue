<template>
    <div id="modal-bulk" class="modal fade" >
        <div class="modal-dialog">
            <div class="modal-content">
                <div class="modal-header ">
                    <h3 class="m-t-none m-b">Upload</h3>
                    <button class="btn btn-default text-right" data-dismiss="modal">X</button>
                </div>
                <div class="modal-body">
                    <div class="row">
                        <form @submit.prevent="uploadExcel()" class="form-inline" role="form">
                            <div class="form-group">
                                <input type="file" name="excel_upload" class="form-control">
                                <button type="submit" class="btn btn-info ml-1"><i class="fa fa-upload" aria-hidden="true"></i> Upload</button>
                            </div>
                        </form>
                    </div>
                </div>
            </div>
        </div>
    </div>
</template>
<script>
    import {EventBus} from  '../../../vue-assets';
    import Mixin from  '../../../mixin';
    export default {

        mixins : [Mixin],

        data(){

            return {
                form : {
                    excel_file : null
                },
            }

        },

        methods : {
            uploadExcel(){
            axios.post(base_url+'admin/excel-import',this.form)
                .then(response => console.log(response.data))
                .catch(error => console.log(error))
            },
        }

    }

</script>