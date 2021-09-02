<template>
  <div class="row">
    <div class="col-lg-12">
      <div class="ibox animated fadeInRightBig">
        <div class="ibox-title">
          <h5>Seller List</h5>
          <div class="ibox-tools">
            <a class="collapse-link">
              <i class="fa fa-chevron-up"></i>
            </a>
            <a class="dropdown-toggle" data-toggle="dropdown" href="#">
              <i class="fa fa-wrench"></i>
            </a>
            <ul class="dropdown-menu dropdown-user">
              <li><a href="#" class="dropdown-item">Config option 1</a></li>
              <li><a href="#" class="dropdown-item">Config option 2</a></li>
            </ul>
            <a class="close-link">
              <i class="fa fa-times"></i>
            </a>
          </div>
        </div>
        <div class="ibox-content">
          <div class="row">
            <div class="col-sm-5 m-b-xs"></div>
            <div class="col-sm-4 m-b-xs"></div>
            <div class="col-sm-3">
              <div class="input-group">
                <input
                  placeholder="Search By Name"
                  type="text"
                  class="form-control form-control-sm"
                  v-model="keyword"
                  @keyup="getseller()"
                />
                <span class="input-group-append">
                  <!--    <button type="button" class="btn btn-sm btn-primary">Go!
                            </button> -->
                </span>
              </div>
            </div>
          </div>
          <div
            class="table-responsive"
            style="margin-top: 15px"
            v-if="!isLoading"
          >
            <table class="table table-bordered">
              <thead>
                <tr>
                  <th>Seller Name</th>
                  <th>Phone</th>
                  <th>Image</th>
                  <th>NID</th>
                  <th>Shop Name</th>
                  <th>File</th>
                  <th>Email</th>
                  <th>Adress</th>
                  <th>Action</th>
                </tr>
              </thead>
              <tbody>
                <tr v-for="(value, index) in sellers.data" :key="index">
                  <td>{{ value.seller_name }}</td>
                  <td>{{ value.mobile_no }}</td>
                  <td>
                    <img
                      v-if="value.avatar"
                      :src="value.avatar"
                      alt="Seller Avatar"
                    />
                  </td>
                  <td>{{ value.nid }}</td>
                  <td>{{ value.shop_name }}</td>
                  <td>
                    <a
                      v-if="value.trade_licence"
                      :href="value.trade_licence"
                      class="btn btn-success btn-sm text-white"
                      >Shop Logo</a
                    >
                    <a
                      v-if="value.trade_licence"
                      :href="value.shop_logo"
                      class="btn btn-secondary btn-sm text-white"
                      >Logo</a
                    >
                  </td>
                  <td>{{ value.email }}</td>
                  <td>{{ value.address }}</td>
                  <td>
                    <a
                      v-if="value.status == 0"
                      @click.prevent="statusChange(1, value.id)"
                      class="btn btn-success"
                      href="#"
                      >Activate Seller</a
                    >
                    <a
                      v-else
                      @click.prevent="statusChange(0, value.id)"
                      class="btn btn-danger"
                      href="#"
                      >Block Seller</a
                    >
                  </td>
                </tr>
              </tbody>
            </table>
          </div>

          <div class="col-md-12 text-center" v-else>
            <img :src="url + 'images/loading.gif'" />
          </div>
        </div>
      </div>

      <div class="ibox animated fadeInRightBig">
        <pagination v-if="sellers" :pageData="sellers"></pagination>
      </div>

      <div class="ibox">
        <!-- <update-seller></update-seller> -->
      </div>
    </div>
  </div>
</template>

<script>
import { EventBus } from "../../../vue-assets";

import Mixin from "../../../mixin";

import Pagination from "../pagination/Pagination";

export default {
  mixins: [Mixin],

  components: {
    pagination: Pagination,
    // "update-seller": Updateseller,
  },

  data() {
    return {
      sellers: [],
      isLoading: false,
      keyword: "",
      status: "",
      url: base_url,
    };
  },

  mounted() {
    this.getseller();
  },

  methods: {
    getseller(page = 1) {
      this.isLoading = true;

      axios
        .get(
          base_url +
            "admin/seller-list?page=" +
            page +
            "&keyword=" +
            this.keyword +
            "&status=" +
            this.status
        )
        .then((response) => {
          this.sellers = response.data;
          this.isLoading = false;
        });
    },

    pageClicked(pageNo) {
      var vm = this;
      vm.getseller(pageNo);
    },

    // edit seller

    // edit(value) {
    //   EventBus.$emit("update-seller", value);
    // },

    // delete seller

    deleteseller(id) {
      Swal.fire(
        {
          title: "Are you sure ?",
          text: "You won't be able to revert this!",
          type: "warning",
          showCancelButton: true,
          confirmButtonColor: "#3085d6",
          cancelButtonColor: "#d33",
          confirmButtonText: "Yes, delete it!",
        },
        () => {}
      ).then((result) => {
        if (result.value) {
          axios
            .get(base_url + "admin/setting/seller/" + id + "/delete")
            .then((res) => {
              this.successMessage(res.data);
              this.getseller();
            });
        }
      });
    },

    statusChange(seller_status, id) {
      Swal.fire(
        {
          title: "Are you sure ?",
          text: "Approving him as seller!",
          type: "warning",
          showCancelButton: true,
          confirmButtonColor: "#3085d6",
          cancelButtonColor: "#d33",
          confirmButtonText: "Yes, Set it!",
        },
        () => {}
      ).then((result) => {
        if (result.value) {
          axios
            .post(base_url + "admin/seller/status/" + id, {
              status: seller_status,
            })
            .then((res) => {
              this.successMessage(res.data);
              this.getseller();
            });
        }
      });
    },
  },
};
</script>