<?php

namespace App\Http\Controllers\Payment;

use App\Http\Controllers\Controller;
use Illuminate\Http\Request;
use App\Http\Requests;
use URL;
use Session;
use Redirect;
use Input;
use App\User;
// use Stripe\Error\Card;
use Stripe;
use App\Model\Order\Order;
use App\Model\Order\OrderDetails;
use App\Model\Setting\PaymentSetting;
use App\Model\Currency;
use App\AllStatic;

class StripeController extends Controller
{

public function postPaymentStripe(Request $request,$order_id)
 {


 	// return $card_no.'-'.$cvc.'-'.$order_id.'-'.$ccexpiry;
     $cred = PaymentSetting::where(['provider' => 'stripe','status' => 1, 'live_status' => 1])->first();
     $currency = Currency::where('currency_status',1)->first();
     $order_data  = Order::find($order_id);
     $expire = explode('-', $request->ccexpiry);

     $stripe = Stripe::setApiKey("$cred->client_secret");

	 try {
	 $token = $stripe->tokens()->create([
		'card'  => [
			'number'    => $request->card_no,
			'exp_month' => $expire[0],
			'exp_year'  => $expire[1],
			'cvc'       => $request->cvc,
		],
	 ]);


	if (!isset($token['id'])) {
		return redirect()->route('checkout.get');
	 }
	 $charge = $stripe->charges()->create([
		'card' => $token['id'],
		'currency' => $currency->code,
		'amount' => (float) $order_data->total_amount,
		'description' => 'wallet',
	 ]);
	 
	 if($charge['status'] == 'succeeded') {
	 	$order = Order::find($order_id);

        $order->payment_status = AllStatic::$paid;
        $order->payment_method = AllStatic::$stripe;
        $order->payment_date =  date('Y-m-d');
        $order->update();
          \Session::flash('success','Payment Successfull by Stripe!!');
          return redirect()->route('user.order');
	 	// return redirect()->route('checkout.get');
	 } else {

	 	\Session::flash('error','Money not add in wallet!!');
	 	// return redirect()->route('checkout.get');
	 	return Redirect::to('/');
	 }
	 } catch (Exception $e) {
	 	\Session::flash('error',$e->getMessage());
	 	return redirect()->route('checkout.get');
	 } catch(\Cartalyst\Stripe\Exception\CardErrorException $e) {
	 	\Session::flash('error',$e->getMessage());
	 	return Redirect::to('/');
	 } catch(\Cartalyst\Stripe\Exception\MissingParameterException $e) {
	 	\Session::flash('error',$e->getMessage());
	 	return Redirect::to('/');
	 }
     }
}
