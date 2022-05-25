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
	}
    
    public function Initiate(Request $request)
    {
        
        $esy = Easy::setup([
            'secret_key' =>  'test-secret-key-45f83522ffff4f5fadda40fd610692c6',
            'checkout_key' => 'test-checkout-key-0f8564801b59493b8d1ec9661983c829',
            'merchant_id' => '100044654',
            // 'domain' => 'http://localhost/swissgroce/public'
        ]);

        // dd($esy);

            $payment = Payment::create([
            'checkout' => [
                'url' => 'http://localhost/swissgroce/public/neteasy/checkout',   // The exact URL where your checkout is hosted (except query parameters and fragments)
                'termsUrl' => 'https://fashion.limmexbd.com/page/Trams-%26-conditions', // Your terms
            ],
            'order' => [
                'currency' => 'NOK',
                'reference' => '1',            // A unique reference for this specific order
                'amount' => 10000,              // Total order amount in cents
                'items' => [
                    [
                        'reference' => '1',        // A unique reference for this specific item
                        'name' => 'Test',
                        'quantity' => 1,
                        'unit' => 'pcs',
                        'unitPrice' => 8000,        // Price per unit except tax in cents
                        'taxRate' => 25000,          // Taxrate (e.g 25.0 in this case),
                        'taxAmount' => 2000,         // The total tax amount for this item in cents,
                        'grossTotalAmount' => 10000, // Total for this item with tax in cents,
                        'netTotalAmount' => 8000,    // Total for this item without tax in cents
                    ]
                ]
            ]
            ]);
    }

    public function checkfile()
    {
        return view('front.payment.neteasy');
    }
}
