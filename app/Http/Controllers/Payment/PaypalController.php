<?php
namespace App\Http\Controllers\Payment;
use App\Http\Controllers\Controller;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Input;
use PayPal\Api\Amount;
use PayPal\Api\Details;
use PayPal\Api\Item;

/** All Paypal Details class **/
use PayPal\Api\ItemList;
use PayPal\Api\Payer;
use PayPal\Api\Payment;
use PayPal\Api\PaymentExecution;
use PayPal\Api\RedirectUrls;
use PayPal\Api\Transaction;
use PayPal\Auth\OAuthTokenCredential;
use PayPal\Rest\ApiContext;
use Redirect;
use Session;
use URL;
use App\Model\Currency;
use App\Model\Order\Order;
use App\Model\Order\OrderDetails;
use App\Model\Setting\PaymentSetting;
use App\AllStatic;

class PaypalController extends Controller
{
    private $_api_context;
    /**
     * Create a new controller instance.
     *
     * @return void
     */

    // public $order_id;

    public function __construct()
	{
        /** PayPal api context **/
        $paypal_conf = \Config::get('paypal');
        $this->_api_context = new ApiContext(new OAuthTokenCredential(
            'AXhhMYItOyEdhEUJCF-wFASr9JGyPFd1f38jv32OtDzrxPiKUwBTLV9ewjgJJuZb8C_G7Nh-YXOil-vj',
            'EF8JKcIf4YOMKtYTLBPiEx9VPenq6qiv5DNXlpJkDuPlIMUCYi16B08RDuLOY8r1VriMRNG563x_InvS')
        );
        $this->_api_context->setConfig($paypal_conf['settings']);
		// $cred = PaymentSetting::where(['provider' => 'paypal','status' => 1, 'live_status' => 1])->first();
	 //        /** PayPal api context **/
	 //        $settings  = config('paypal.settings');
	 //        $client_id = config('paypal.client_id');
	 //        $secret    = config('paypal.secret');
	 //        // $client_id = $cred->client_id;
	 //        // $secret    = $cred->client_secret;
	 //        $this->_api_context = new ApiContext(new OAuthTokenCredential(
	 //           $client_id,
	 //           $secret)
	 //        );
	 //        $this->_api_context->setConfig($settings);
	}

    public function payWithpaypal($order_id)
    {
    	$order_data  = Order::find($order_id);
    	$details_data  = OrderDetails::with('product:id,product_name,selling_price')->where('order_id',$order_id)->get();
    	$currency = Currency::where('currency_status',1)->first();

        $payer = new Payer();
        $payer->setPaymentMethod('paypal');
   
	    // Set item list
	    $all_item = [];
        $subtotal = 0;
	    foreach ($details_data as $value) {
	    	$item = 'name'.$value->id;
			$item = new Item();
			$item->setName($value->product->product_name)
			  ->setCurrency("$currency->code")
			  ->setQuantity($value->quantity)
			  ->setPrice(10);
			$all_item[] = $item;
            $subtotal += $value->total_selling_price;
	    }
		$itemList = new ItemList();
		$itemList->setItems($all_item);

        // $details = new Details();
        // $details->setSubtotal((float)$subtotal)
        //         // ->setTax(5)
        //         ->setShipping((float) $order_data->shipping_amount);
                
		// Set payment amount
        $total = $order_data->total_amount+$order_data->shipping_amount;
		$amount = new Amount();
		$amount->setCurrency($currency->code)
		  ->setTotal(10);
          // ->setDetails($details);

		$transaction = new Transaction();
        $transaction->setAmount($amount)
            ->setItemList($itemList)
            ->setDescription('Your transaction description');
 
        // dd($transaction);
        $redirectUrls = new RedirectUrls();
        $redirectUrls->setReturnUrl(URL::route('status',$order_id)) /** Specify return URL **/
            ->setCancelUrl(URL::route('status',$order_id));

		// Create the full payment object
		  $payment = new Payment();
		    $payment->setIntent('Sale')
		        ->setPayer($payer)
		        ->setRedirectUrls($redirectUrls)
		        ->setTransactions(array($transaction));

        dd($payment->create($this->_api_context)); exit; 

        try {

            $payment->create($this->_api_context);

        } catch (\PayPal\Exception\PPConnectionException $ex) {

            if (\Config::get('app.debug')) {

                \Session::flash('error', 'Connection timeout');
                return Redirect::to('/');

            } else {

                \Session::flash('error', 'Some error occur, sorry for inconvenient');
                return Redirect::to('/');

            }

        }

        foreach ($payment->getLinks() as $link) {

            if ($link->getRel() == 'approval_url') {

                $redirect_url = $link->getHref();
                break;

            }

        }

        /** add payment ID to session **/
        Session::put('paypal_payment_id', $payment->getId());

        if (isset($redirect_url)) {

            /** redirect to paypal **/
            return Redirect::away($redirect_url);

        }

        \Session::flash('error', 'Unknown error occurred');
        return Redirect::to('/');

    }

    public function getPaymentStatus($order_id)
    {
        /** Get the payment ID before session clear **/
        $payment_id = Session::get('paypal_payment_id');

        /** clear the session payment ID **/
        Session::forget('paypal_payment_id');
        if (empty(\Request::get('PayerID')) || empty(\Request::get('token'))) {

            \Session::put('error', 'Payment failed');
            return Redirect::to('/');

        }

        $payment = Payment::get($payment_id, $this->_api_context);
        $execution = new PaymentExecution();
        $execution->setPayerId(\Request::get('PayerID'));

        /**Execute the payment **/
        $result = $payment->execute($execution, $this->_api_context);

        if ($result->getState() == 'approved') {
            $order = Order::find($order_id);

           $order->payment_status = AllStatic::$paid;
           $order->payment_method = AllStatic::$paypal;
           $order->update();

            \Session::flash('success', 'Payment success with Paypal');
            return Redirect::to('/');

        }

        \Session::flash('error', 'Payment failed!');
        return Redirect::to('/');

    }

}