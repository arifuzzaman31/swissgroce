<template>
  <div>
    <div id="modal-form" class="modal fade">
      <div class="modal-dialog modal-custom">
        <div class="modal-content">
          <div class="modal-header">
            <h3 class="m-t-none m-b">Add Product</h3>
            <button class="btn btn-default text-right" data-dismiss="modal">
              X
            </button>
          </div>
          <div class="modal-body">
            <form @submit.prevent="save()">
              <div class="row">
                <div
                  class="col-md-12"
                  v-if="validation_error"
                  style="margin-top: 20px"
                >
                  <div class="form-group">
                    <div>
                      <ul>
                        <li
                          class="text-danger"
                          v-for="error in validation_error"
                          :key="error[0]"
                        >
                          {{ error[0] }}
                        </li>
                      </ul>
                    </div>
                  </div>
                </div>
              </div>
              <div class="row">
                <div class="col-md-4">
                  <div class="form-group">
                    <label>Product Name*</label>
                    <input
                      type="text"
                      v-model="product.product_name"
                      class="form-control"
                      placeholder="Product Name"
                    />
                  </div>
                </div>

                <div class="col-md-4">
                  <div class="form-group">
                    <label>Product Native Name</label>
                    <input
                      type="text"
                      v-model="product.product_native_name"
                      class="form-control"
                      placeholder="Product Native Name"
                    />
                  </div>
                </div>

                <div class="col-md-4">
                  <div class="form-group">
                    <label>Category*</label>
                    <multiselect
                      v-model="product.category"
                      deselect-label
                      track-by="id"
                      label="category_name"
                      :searchable="true"
                      open-direction="bottom"
                      placeholder="Chose Category"
                      :options="categories"
                      @input="getSubCategory()"
                      :disabled="false"
                    ></multiselect>
                  </div>
                </div>

                <div class="col-md-4">
                  <div class="form-group">
                    <label>Sub Category*</label>
                    <multiselect
                      v-model="product.sub_category"
                      deselect-label
                      track-by="id"
                      label="sub_category_name"
                      :loading="isCategoryLoading"
                      :searchable="true"
                      open-direction="bottom"
                      placeholder="Chose Sub Category"
                      :options="sub_categories"
                      @input="getSubSubCategories()"
                      :disabled="false"
                    ></multiselect>
                  </div>
                </div>

                <div class="col-md-4">
                  <div class="form-group">
                    <label>Sub Sub Category</label>
                    <multiselect
                      v-model="product.sub_sub_category"
                      deselect-label
                      track-by="id"
                      label="sub_sub_category_name"
                      :loading="isSubCategoryLoading"
                      :searchable="true"
                      open-direction="bottom"
                      placeholder="Chose Sub Sub Category"
                      :options="sub_sub_categories"
                      @input="getBrand()"
                      :disabled="false"
                    ></multiselect>
                  </div>
                </div>

                <div class="col-md-4">
                  <div class="form-group">
                    <label>Brand</label>
                    <multiselect
                      v-model="product.brand"
                      deselect-label
                      track-by="id"
                      label="brand_name"
                      :loading="isBrandLoading"
                      :searchable="true"
                      open-direction="bottom"
                      placeholder="Chose a Brand"
                      :options="brands"
                      :disabled="false"
                    ></multiselect>
                  </div>
                </div>

                <div class="col-md-4">
                  <div class="form-group">
                    <label>Stock Quantity*</label>
                    <input
                      type="number"
                      v-model="product.quantity"
                      class="form-control"
                      placeholder="Product Quantity"
                    />
                  </div>
                </div>

                <div class="col-md-4">
                  <div class="form-group">
                    <label>Quantity Unit</label>
                    <input
                      type="text"
                      v-model="product.quantity_unit"
                      class="form-control"
                      placeholder="Ex: 1 pieces,1/2 Kg,250gram,1kg per bag"
                    />
                  </div>
                </div>
                <div class="col-md-4">
                  <div class="form-group">
                    <label>Cost Price/Quantity*</label>
                    <input
                      type="text"
                      v-model="product.buying_price"
                      class="form-control"
                      placeholder="Cost Price or Buying Price"
                    />
                  </div>
                </div>
                <div class="col-md-4">
                  <div class="form-group">
                    <label>Cost Price/Quantity*</label>
                    <input
                      type="text"
                      v-model="product.buying_price"
                      class="form-control"
                      placeholder="Cost Price or Buying Price"
                    />
                  </div>
                </div>

                <div class="col-md-4">
                  <div class="form-group">
                    <label>Sale Price/Quantity*</label>
                    <input
                      type="text"
                      v-model="product.selling_price"
                      class="form-control"
                      placeholder="Sale Price or Saling Price"
                    />
                  </div>
                </div>

                <div class="col-md-4">
                  <div class="form-group">
                    <label>Sale Price/Quantity*</label>
                    <input
                      type="text"
                      v-model="product.selling_price"
                      class="form-control"
                      placeholder="Sale Price or Saling Price"
                    />
                  </div>
                </div>

                <div class="col-md-4">
                  <div class="form-group">
                    <label>Product Tags*</label>
                    <multiselect
                      v-model="product.product_tag"
                      tag-placeholder="Add this as new tag"
                      placeholder="Search or add a tag"
                      label="keyword_name"
                      track-by="id"
                      :options="tags"
                      :multiple="true"
                      :taggable="true"
                      @tag="addTag"
                    ></multiselect>
                  </div>
                </div>

                <!-- color  -->

                <div class="col-md-3" v-if="trial_setting.status == 1">
                  <div class="form-group">
                    <label>Trialable</label>
                    <select class="form-control" v-model="product.trialable">
                      <option value="1">ON</option>
                      <option value="0">OFF</option>
                    </select>
                  </div>
                </div>

                <div class="col-md-4">
                  <div class="form-group">
                    <label
                      >Main/Feature Image
                      <small
                        >(600X600 or 350X350 make sure every image is same
                        sizes)</small
                      >
                      *</label
                    >
                    <br />
                    <div
                      class="fileinput fileinput-new"
                      data-provides="fileinput"
                    >
                      <span class="btn btn-block btn-primary btn-file"
                        ><span class="fileinput-new"
                          ><i class="fa fa-camera"></i> Chose Image</span
                        >
                        <span class="fileinput-exists">Change Image</span
                        ><input type="file" name="..." @change="onImageChange"
                      /></span>
                      <img
                        style="height: 80px"
                        v-if="product.image"
                        :src="product.image"
                      />
                    </div>
                  </div>
                </div>

                <div class="col-md-4">
                  <div class="form-group">
                    <label
                      >Multiple Image
                      <small
                        >(600X600 or 350X350 make sure every image is same
                        sizes)</small
                      ></label
                    >
                    <br />
                    <div
                      class="fileinput fileinput-new"
                      data-provides="fileinput"
                    >
                      <span class="btn btn-block btn-primary btn-file"
                        ><span class="fileinput-new"
                          ><i class="fa fa-camera"></i> Chose Image</span
                        >
                        <span class="fileinput-exists">Change Image</span
                        ><input
                          id="attachments"
                          type="file"
                          multiple="multiple"
                          name="attachments"
                          @change="uploadFieldChange"
                      /></span>
                    </div>

                    <div
                      class="attachment-holder animated fadeIn"
                      v-cloak
                      v-for="(attachment, index) in product.attachments"
                      :key="index"
                    >
                      <span class="label label-primary">{{
                        attachment.name +
                        " (" +
                        Number((attachment.size / 1024 / 1024).toFixed(1)) +
                        "MB)"
                      }}</span>
                      <span
                        class=""
                        style="background: red; cursor: pointer"
                        @click.prevent="removeAttachment(attachment)"
                        ><button class="btn btn-xs btn-danger">X</button></span
                      >
                    </div>
                  </div>
                </div>

                <div class="col-md-12">
                  <div class="form-group">
                    <label>Chose Color Optional</label>
                    <span class="float-right" @click="colorModal()"
                      >Add Color</span
                    >
                    <multiselect
                      v-model="selected_color"
                      id="ajax"
                      label="name"
                      track-by="id"
                      placeholder="Choose Color"
                      open-direction="bottom"
                      :options="colors"
                      :searchable="true"
                      :internal-search="true"
                      :clear-on-select="true"
                      :close-on-select="true"
                      :max-height="600"
                      :show-no-results="false"
                      :hide-selected="true"
                      @input="onColorChange"
                    >
                    </multiselect>
                  </div>
                  <div class="row" v-if="product.color.length > 0">
                    <div class="col-md-12">
                      <div class="table-responsive">
                        <h4>Color Variation</h4>
                        <table class="table">
                          <thead>
                            <tr>
                              <th>Color</th>
                              <th>Qty</th>
                              <th>Action</th>
                            </tr>
                          </thead>

                          <tbody>
                            <tr
                              v-for="(product_color, index) in product.color"
                              :key="product_color.id"
                            >
                              <td>
                                <p
                                  class="badge"
                                  :style="{
                                    'background-color':
                                      product_color.color_code,
                                  }"
                                >
                                  {{ product_color.name }}
                                </p>
                              </td>
                              <td>
                                <input
                                  type="number"
                                  name=""
                                  v-model="product.color[index].quantity"
                                  id=""
                                  class="form-control"
                                />
                              </td>
                              <td>
                                <a
                                  href=""
                                  @click.prevent="removeProductColor(index)"
                                  class="btn btn-danger"
                                  >X</a
                                >
                              </td>
                            </tr>
                            <tr>
                              <td></td>
                              <td>
                                <strong>TOTAL: {{ totalColorQty }}</strong>
                              </td>
                              <td></td>
                            </tr>
                          </tbody>
                        </table>
                      </div>
                    </div>
                  </div>
                </div>
                <div class="col-md-12">
                  <div class="form-group">
                    <label>Chose Size optional</label>
                    <multiselect
                      v-model="selected_size"
                      id="ajax"
                      label="name"
                      track-by="id"
                      placeholder="Choose Size"
                      open-direction="bottom"
                      :options="sizes"
                      :searchable="true"
                      :internal-search="true"
                      :clear-on-select="true"
                      :close-on-select="true"
                      :max-height="600"
                      :show-no-results="false"
                      :hide-selected="true"
                      @input="onSizeChange"
                    >
                    </multiselect>
                  </div>
                  <div class="row" v-if="product.size.length > 0">
                    <div class="col-md-12">
                      <div class="table-responsive">
                        <h4>Size Variation</h4>
                        <table class="table">
                          <thead>
                            <tr>
                              <th>Size</th>
                              <th>Qty</th>
                              <th>Action</th>
                            </tr>
                          </thead>

                          <tbody>
                            <tr
                              v-for="(product_size, index) in product.size"
                              :key="product_size.id"
                            >
                              <td>{{ product_size.name }}</td>
                              <td>
                                <input
                                  type="number"
                                  name=""
                                  value="1"
                                  id=""
                                  class="form-control"
                                  v-model="product.size[index].quantity"
                                />
                              </td>
                              <td>
                                <a
                                  href=""
                                  @click.prevent="removeProductSize(index)"
                                  class="btn btn-danger"
                                  >X</a
                                >
                              </td>
                            </tr>
                            <tr>
                              <td></td>
                              <td>
                                <strong>TOTAL: {{ totalSizeQty }}</strong>
                              </td>
                              <td></td>
                            </tr>
                          </tbody>
                        </table>
                      </div>
                    </div>
                  </div>
                </div>

                <div class="col-md-12">
                  <div class="form-group">
                    <label>Product Description</label>
                    <vue-editor v-model="product.description"></vue-editor>
                  </div>
                </div>

                <div class="col-md-12">
                  <button type="submit" id="btn-edit" class="btn btn-primary">
                    {{ button_name }}
                  </button>
                  <button
                    type="close"
                    class="btn btn-default"
                    data-dismiss="modal"
                  >
                    Close
                  </button>
                </div>
              </div>
            </form>
          </div>
        </div>
      </div>
    </div>

    <!-- <div id="modal-color" class="modal fade" >
		<div class="modal-dialog modal-lg">
			<div class="modal-content">
				<div class="modal-header ">
					<h3 class="m-t-none m-b">Add Color</h3>
					<button class="btn btn-default text-right" onclick="document.getElementById('modal-color').style.display='none'">X</button>
				</div>
				<div class="modal-body">
					<form>
						<div class="row">
							<div class="col-md-12" v-if="validation_error" style="margin-top: 20px">
								<div class="form-group">

									<div>
										<ul>
											<li class="text-danger" v-for="error in validation_error" :key="error[0]">{{ error[0] }}</li>
										</ul>
									</div>

								</div>
							</div>
						</div>
						<div class="row">
							<div class="col-md-4">
								<div class="form-group">
									<label>Color Name*</label> 
									<input type="text" v-model="color_form.name"   class="form-control" placeholder="Color Name">
								</div>
						    </div>						

						    <div class="col-md-4">
								<div class="form-group">
									<label>Color*</label> 
									<input type="color" v-model="color_form.color_code"   class="form-control" placeholder="Select Color">
								</div>
							</div>	
						    <div class="col-md-4">
								<div class="form-group">
									<label>Color Code*</label> 
									<input type="text" v-model="color_form.color_code" class="form-control" placeholder="Color Code">
								</div>
							</div>	
						</div>	
					</form>
                    <div class="row">								
                        <div class="col-md-12 text-right">
                            <button type="submit" class="btn btn-primary"  @click.prevent="addColor()">{{ button_name }}</button>
                            <button type="close" class="btn btn-default" onclick="document.getElementById('modal-color').style.display='none'">Close</button>
                        </div>
                    </div>
				</div>
			</div>
		</div>
	</div> -->
  </div>
</template>

<script>
import { EventBus } from "../../../vue-assets";
import Mixin from "../../../mixin";

import { VueEditor } from "vue2-editor";
import Multiselect from "vue-multiselect";

export default {
  mixins: [Mixin],

  props: ["categories", "trial_setting"],

  components: {
    VueEditor,
    Multiselect,
  },

  data() {
    return {
      product: {
        product_name: "",
        product_native_name: "",
        category: "",
        sub_category: "",
        sub_sub_category: "",
        brand: "",
        quantity: "",
        quantity_unit: "",
        buying_price: "",
        selling_price: "",
        product_tag: [],
        image: "",
        size: [],
        color: [],
        trialable: 0,
        attachments: [],
        description: "",
        status: 1,
      },

      selected_color: null,
      selected_size: null,

      color_form: {
        from: "createproduct",
        name: "",
        color_code: "",
      },

      data: new FormData(),

      sub_categories: [],
      sub_sub_categories: [],

      brands: [],
      tags: [],

      sizes: [],
      colors: [],

      isCategoryLoading: false,
      isSubCategoryLoading: false,
      isBrandLoading: false,

      button_name: "Save",
      validation_error: null,
    };
  },

  mounted() {
    this.getColors();
    this.getSize();
  },

  methods: {
    // main feature image
    onImageChange(e) {
      let files = e.target.files || e.dataTransfer.files;
      if (!files.length) return;
      this.createImage(files[0]);
    },
    // creating main feature image
    createImage(file) {
      let reader = new FileReader();
      let vm = this;
      reader.onload = (e) => {
        vm.product.image = e.target.result;
      };
      reader.readAsDataURL(file);
    },

    // multiple image if any

    getAttachmentSize() {
      this.upload_size = 0; // Reset to beginningƒ
      this.product.attachments.map((item) => {
        this.upload_size += parseInt(item.size);
      });

      this.upload_size = Number(this.upload_size.toFixed(1));
      this.$forceUpdate();
    },
    // for encytype and multiple image we have to bind our data this way
    prepareFields() {
      if (this.product.attachments.length > 0) {
        for (var i = 0; i < this.product.attachments.length; i++) {
          let attachment = this.product.attachments[i];
          this.data.append("attachments[]", attachment);
        }
      }
      this.data.append("product_name", this.product.product_name);
      this.data.append("product_native_name", this.product.product_native_name);
      this.data.append(
        "category",
        this.product.category.id ? this.product.category.id : ""
      );
      this.data.append(
        "sub_category",
        this.product.sub_category.id ? this.product.sub_category.id : ""
      );
      this.data.append(
        "sub_sub_category",
        this.product.sub_sub_category.id ? this.product.sub_sub_category.id : ""
      );
      this.data.append(
        "brand",
        this.product.brand.id ? this.product.brand.id : ""
      );
      this.data.append("trialable", this.product.trialable);
      this.data.append("quantity", this.product.quantity);
      this.data.append("quantity_unit", this.product.quantity_unit);
      this.data.append("buying_price", this.product.buying_price);
      this.data.append("selling_price", this.product.selling_price);
      this.data.append("description", this.product.description);
      this.data.append("image", this.product.image);

      if (this.product.product_tag.length > 0) {
        this.product.product_tag.forEach((tag, i) =>
          this.data.append(`product_tag[${i}]`, tag.keyword_name)
        );
      }
      if (this.product.size.length > 0) {
        this.data.append("product_size", JSON.stringify(this.product.size));
        this.data.append("total_size_qty", this.totalSizeQty);
      }
      if (this.product.color.length > 0) {
        this.data.append("product_color", JSON.stringify(this.product.color));
        this.data.append("total_color_qty", this.totalColorQty);
      }
      this.data.append("status", this.product.status);
    },
    removeAttachment(attachment) {
      this.product.attachments.splice(
        this.product.attachments.indexOf(attachment),
        1
      );

      this.getAttachmentSize();
    },
    // This function will be called every time you add a file
    uploadFieldChange(e) {
      var files = e.target.files || e.dataTransfer.files;
      if (!files.length) return;
      for (var i = files.length - 1; i >= 0; i--) {
        this.product.attachments.push(files[i]);
      }
      // Reset the form to avoid copying these files multiple times into this.attachments
      document.getElementById("attachments").value = [];
    },

    save() {
      this.button_name = "Saving...";

      this.prepareFields();
      var config = {
        headers: { "Content-Type": "multipart/form-data" },
        onUploadProgress: function (progressEvent) {
          this.percentCompleted = Math.round(
            (progressEvent.loaded * 100) / progressEvent.total
          );
          this.$forceUpdate();
        }.bind(this),
      };

      axios
        .post(base_url + "admin/product", this.data, config)
        .then((response) => {
          if (response.data.status === "success") {
            $("#modal-form").modal("hide");

            this.resetForm();
            this.successMessage(response.data);
            EventBus.$emit("product-created");

            this.button_name = "Save";
          } else {
            this.successMessage(response.data);
            this.button_name = "Save";
          }

          this.data = new FormData();
        })
        .catch((err) => {
          if (err.response.status == 422) {
            this.validation_error = err.response.data.errors;

            this.validationError();

            this.data = new FormData();

            this.button_name = "Save";
          } else {
            this.successMessage(err);

            // this.isloading = false;
            this.button_name = "Save";
            this.data = new FormData();
          }
        });
    },

    getSubCategory() {
      this.product.sub_category = "";
      this.product.sub_sub_category = "";
      this.product.brand = "";
      this.sub_categories = [];
      this.sub_sub_categories = [];
      this.brands = [];
      if (this.product.category === "") {
        this.sub_categories = [];
      } else {
        this.isCategoryLoading = true;
        axios
          .get(base_url + "admin/get-subcategory/" + this.product.category.id)
          .then((response) => {
            this.sub_categories = response.data;
            this.isCategoryLoading = false;
          });
      }
    },
    getSize() {
      axios
        .get(base_url + "admin/size-list?no_paginate=yes")
        .then((response) => {
          this.sizes = response.data;
        });
    },

    getSubSubCategories() {
      this.product.sub_sub_category = "";
      this.product.brand = "";
      this.sub_sub_categories = [];
      this.brands = [];
      if (this.product.sub_category === "") {
        this.sub_sub_categories = [];
      } else {
        this.isSubCategoryLoading = true;
        axios
          .get(
            base_url +
              "admin/get-sub-subcategory/" +
              this.product.sub_category.id
          )
          .then((response) => {
            this.sub_sub_categories = response.data;
            this.isSubCategoryLoading = false;
          });
      }
    },

    getColors() {
      axios.get(base_url + "admin/get-color").then((response) => {
        this.colors = response.data;
      });
    },
    getBrand() {
      this.product.brand = "";
      this.brands = [];
      if (this.product.sub_sub_category === "") {
        this.brands = [];
      } else {
        this.isBrandLoading = true;
        axios
          .get(base_url + "admin/get-brand/" + this.product.sub_sub_category.id)
          .then((response) => {
            this.brands = response.data;
            this.isBrandLoading = false;
          });
      }
    },

    addTag(newTag) {
      const tag = {
        keyword_name: newTag,
        id: newTag.substring(0, 2) + Math.floor(Math.random() * 10000000),
      };
      this.tags.push(tag);
      this.product.product_tag.push(tag);
    },

    colorModal() {
      $("#modal-color").modal("show");
    },

    addColor() {
      // this.colorCodeValidation(this.form.color_code)
      var code = this.color_form.color_code.trim();
      if (code.indexOf("#") > 0 || code.indexOf("#") != 0 || code.length != 7) {
        this.successMessage({
          status: "error",
          message: "Enter Invalid Color Code!",
        });
        return;
      }

      axios
        .post(base_url + "admin/product-color", this.color_form)
        .then((response) => {
          $("#modal-color").modal("hide");
          this.resetColorForm();
          console.log(response.data);
          this.colors.push(response.data);
          this.product.color.push(response.data);
          // $('#modal-form').modal('show')
        })
        .catch((err) => {
          if (err.response.status == 422) {
            this.validation_error = err.response.data.errors;

            this.validationError();
          } else {
            this.successMessage(err);
          }
        });
    },

    resetColorForm() {
      this.color_form = {
        name: "",
        color_code: "",
      };
    },

    resetForm() {
      this.data = new FormData();
      this.product = {
        product_name: "",
        product_native_name: "",
        category: "",
        sub_category: "",
        sub_sub_category: "",
        brand: "",
        quantity: "",
        quantity_unit: "",
        buying_price: "",
        selling_price: "",
        product_tag: [],
        image: "",
        color: [],
        size: [],
        attachments: [],
        description: "",
        status: 1,
      };

      this.validation_error = null;
      this.sub_categories = [];
      this.sub_sub_categories = [];
      this.brands = [];
      this.tags = [];
    },

    //  color pushed
    onColorChange() {
      let addColor = {
        ...this.selected_color,
        quantity: 1,
      };

      let colorInList = this.colorWithId(this.selected_color.id);
      if (colorInList) {
        this.successMessage({
          status: "info",
          message: "Color already selected",
        });
      } else {
        this.product.color.push(addColor);
      }
    },
    colorWithId(id) {
      let ob = Object.values(this.product.color);
      return ob.find((color) => color.id == id);
    },
    removeProductColor(index) {
      this.product.color.splice(index, 1);
    },
    //  color pushed
    onSizeChange() {
      let addSize = {
        ...this.selected_size,
        quantity: 1,
      };

      let sizeInList = this.sizeWithId(this.selected_size.id);
      if (sizeInList) {
        this.successMessage({
          status: "info",
          message: "size already selected",
        });
      } else {
        this.product.size.push(addSize);
      }
    },
    sizeWithId(id) {
      let ob = Object.values(this.product.size);
      return ob.find((size) => size.id == id);
    },
    removeProductSize(index) {
      this.product.size.splice(index, 1);
    },
  },
  computed: {
    totalColorQty() {
      if (this.product.color.length <= 0) {
        return 0;
      }
      let sum = 0;
      this.product.color.forEach((item) => {
        sum += Number(item.quantity);
      });
      return sum;
    },
    totalSizeQty() {
      if (this.product.size.length <= 0) {
        return 0;
      }
      let sum = 0;
      this.product.size.forEach((item) => {
        sum += Number(item.quantity);
      });
      return sum;
    },
  },
};
</script>

<style scoped="">
.modal-custom {
  max-width: 90% !important;
}

@media screen and (max-width: 573px) {
  .modal-custom {
    max-width: 100% !important;
    background-color: #000 !important;
  }
}
</style>