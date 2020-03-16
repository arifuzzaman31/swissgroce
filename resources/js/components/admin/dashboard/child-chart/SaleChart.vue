<script>

import { Line } from "vue-chartjs";
export default {
  extends: Line,
  data() {
    return {
      // gradient: null,
      cat_name : ['saif','fgfd','hgf','ert','df'],
      cat_data : [40,76, 34,60,90],
      gradient2: null,
    };
  },
  mounted() {
    this.setupStyle();
    this.generateChart();
  },

  methods : {

  	setupStyle(){

    this.gradient2 = this.$refs.canvas
      .getContext("2d")
      .createLinearGradient(0, 0, 0, 450);

    this.gradient2.addColorStop(0, "rgba(0, 231, 255, 0.9)");
    this.gradient2.addColorStop(0.5, "rgba(0, 231, 255, 0.25)");
    this.gradient2.addColorStop(1, "rgba(140, 33, 1, 0)");

  	},
  	generateChart(){
  	 this.renderChart(
      {
        labels: this.cat_name,
        datasets: [
          {
            label: "Current Stock",
            borderColor: "#05CBE1",
            pointBackgroundColor: "white",
            pointBorderColor: "black",
            borderWidth: 1,
            backgroundColor: this.gradient2,
            data: this.cat_data,
          }
        ]
      },
      { responsive: true, maintainAspectRatio: false }
    );
  	},

  	// getCatData(){
  	// 	axios.get(base_url+'admin/category-stock/chart')
   //          .then(response => {
   //              response.data.map((value,index) => {
   //                  this.cat_data.push(Number(value.quantity));
   //                  this.cat_name.push(value.category.category_name);
   //          });
   //      });
  	// }
  },
}
</script>