<template>
  <div class="offer">
    <!-- <a href="" class="btn theme-background color-white" title="Add To Trial">
     <i class="lni lni-tshirt"></i>
   </a> -->
    <a :href="url + 'product/' + product.id + '/' + product.product_slug">
      <img v-lazy="product.feature_image" class="img-fluid" />
    </a>
    <div class="content">
      <a
        :href="url + 'product/' + product.id + '/' + product.product_slug"
        class="name"
        >{{ product.product_name }}</a
      >
      <p class="qty_unit">
        <small>{{ product.quantity_unit }}</small>
      </p>
      <span class="regular-price" v-if="product.discount_status == 1"
        >{{ currency.symbol
        }}{{
          (product.selling_price - product.discount_amount) | formatPrice
        }}</span
      >
      <span class="regular-price" v-else
        >{{ currency.symbol }}{{ product.selling_price }}</span
      >

      <span
        class="discount-price"
        v-if="product.discount_status == 1 && product.discount_amount > 0"
        >{{ currency.symbol }}{{ product.selling_price | formatPrice }}</span
      >

      <a
        @click.prevent="
          addToCart(
            product.id,
            product.product_name,
            product.quantity_unit,
            1,
            product.current_quantity,
            product.discount_status == 1 && product.discount_amount > 0
              ? product.selling_price - product.discount_amount
              : product.selling_price,
            product.feature_image,
            product.discount_status == 1 && product.discount_amount > 0
              ? product.discount_amount
              : 0
          )
        "
        href=""
        class="button button-sm add_to_cart_button"
      >
        {{ cart_button }} <i class="lni-shopping-basket"></i
      ></a>
    </div>
  </div>
</template>

<script>
import { EventBus } from "../../../vue-assets";
import Mixin from "../../../mixin";

export default {
  props: ["currency", "product"],
  mixins: [Mixin],
  data() {
    return {
      url: base_url,
      cart_button: "Add to Cart",
    };
  },

  methods: {
    addToCart(
      id,
      product_name,
      qty_unit,
      qty,
      current_qty,
      price,
      product_image,
      discount
    ) {
      if (
        this.product.product_size.length > 1 ||
        this.product.product_color.length > 1
      ) {
        EventBus.$emit("open-size-modal", this.product);
        return false;
      }

      this.playCartSound();

      this.cart_button = "Adding...";
      axios
        .post(base_url + "add-to-cart", {
          id: id,
          product_name: product_name,
          qty_unit: qty_unit,
          qty: qty,
          current_qty: current_qty,
          price: price,
          product_image: product_image,
          discount: discount,
        })
        .then((response) => {
          if (response.data.status === "success") {
            this.$store.dispatch("getCart");
            this.cart_button = "Add to Cart";
            this.successMessage(response.data);
          } else {
            this.successMessage(response.data);
            this.cart_button = "Add to Cart";
          }
        });
    },
  },
};
</script>

<style>
</style>


