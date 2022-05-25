<html>
  <head>
    <title>Example checkout</title>
    <script src="https://test.checkout.dibspayment.eu/v1/checkout.js?v=1"></script>
    <!-- or if in production: -->
    <script src="https://checkout.dibspayment.eu/v1/checkout.js?v=1"></script> 
  </head>
  <body>

    <div id="easy-complete-checkout"></div>
    <script>
      
        const checkout = new Dibs.Checkout({
          checkoutKey: "test-checkout-key-0f8564801b59493b8d1ec9661983c829", // Checkout Key
          paymentId: "1008", // Payment ID created in the backend integration
          partnerMerchantNumber: "100044654", // Merchant ID
          containerId: "easy-complete-checkout", // Container element where the checkout form should be created
        })

        checkout.on('payment-completed', ({ paymentId }) => {
          // Payment is completed, do what you need to do here
        })
    
    </script>
    
 </body>
</html>