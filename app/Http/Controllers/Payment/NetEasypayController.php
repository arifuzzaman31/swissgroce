<?php

namespace App\Http\Controllers\Payment;

use App\Http\Controllers\Controller;
use Illuminate\Http\Request;
use Nets\Easy;
use Nets\Easy\Payment;

class NetEasypayController extends Controller
{
    private $netEasySecret = '';
    private $checkoutKey = '';

     public function __construct()
	{
        /** Razor api credential **/
		// $cred = PaymentSetting::where(['provider' => 'NetEasy','status' => 1])->first();

	    $this->netEasySecret = 'test-secret-key-45f83522ffff4f5fadda40fd610692c6';
	    $this->checkoutKey = 'test-checkout-key-0f8564801b59493b8d1ec9661983c829';
        // 'merchant_id' => '100044654',
	}
    
    public function Initiate(Request $request)
    {

        $payload = '{
            "checkout": {
              "integrationType": "EmbeddedCheckout",
              "url": "http://belontory.limmexbd.com/checkout.html",
              "termsUrl": "http://belontory.limmexbd.com/terms.html"
            },
            "order": {
              "items": [
                {
                  "reference": "ref42",
                  "name": "Demo product",
                  "quantity": 2,
                  "unit": "hours",
                  "unitPrice": 80000,
                  "grossTotalAmount": 160000,
                  "netTotalAmount": 160000
                }
              ],
              "amount": 160000,
              "currency": "SEK",
              "reference": "Demo Order"
            }
          }';
        assert(json_decode($payload) && json_last_error() == JSON_ERROR_NONE);

        $ch = curl_init('https://test.api.dibspayment.eu/v1/payments');
        curl_setopt($ch, CURLOPT_CUSTOMREQUEST, 'POST');
        curl_setopt($ch, CURLOPT_POSTFIELDS, $payload);
        curl_setopt($ch, CURLOPT_RETURNTRANSFER, true);
        curl_setopt($ch, CURLOPT_HTTPHEADER, array(                                                                         
                'Content-Type: application/json',
                'Accept: application/json',
                'Authorization: test-secret-key-45f83522ffff4f5fadda40fd610692c6'));                                                
        $result = curl_exec($ch);
        return $result;
        // echo($result);
        // dd($result);
    }

    public function checkfile()
    {
        return view('front.payment.neteasy');
    }
}
