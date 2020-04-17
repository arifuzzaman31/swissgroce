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

class StripeController extends Controller
{

public function postPaymentStripe($order_id)
 {
     $cred = PaymentSetting::where(['provider' => 'stripe','status' => 1, 'live_status' => 1])->first();
     $order_data  = Order::find($order_id);
     $expire = explode('/', $order_data->ccexpiry);

     $stripe = Stripe::setApiKey("$cred->client_secret");

	 try {
	 $token = $stripe->tokens()->create([
		'card'  => [
		'number'    => $order_data->card_no,
		'exp_month' => $expire[0],
		'exp_year'  => $expire[1],
		'cvc'       => $order_data->cvcnumber,
		],
	 ]);


	if (!isset($token['id'])) {
		return redirect()->route('checkout.get');
	 }
	 $charge = $stripe->charges()->create([
	 'card' => $token['id'],
	 'currency' => 'USD',
	 'amount' => (float) $order_data->total_amount,
	 'description' => 'wallet',
	 ]);
	 
	 if($charge['status'] == 'succeeded') {

          \Session::put('success','Payment Successfull by Stripe!!');
          return Redirect::to('/');
	 	// return redirect()->route('checkout.get');
	 } else {

	 	\Session::put('error','Money not add in wallet!!');
	 	// return redirect()->route('checkout.get');
	 	return Redirect::to('/');
	 }
	 } catch (Exception $e) {
	 	\Session::put('error',$e->getMessage());
	 	return redirect()->route('checkout.get');
	 } catch(\Cartalyst\Stripe\Exception\CardErrorException $e) {
	 	\Session::put('error',$e->getMessage());
	 	return Redirect::to('/');
	 } catch(\Cartalyst\Stripe\Exception\MissingParameterException $e) {
	 	\Session::put('error',$e->getMessage());
	 	return Redirect::to('/');
	 }
     }
}
