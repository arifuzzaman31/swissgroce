<?php

namespace App\Mail;

use Illuminate\Bus\Queueable;
use Illuminate\Contracts\Queue\ShouldQueue;
use Illuminate\Mail\Mailable;
use Illuminate\Queue\SerializesModels;

class invoicemail extends Mailable
{
    use Queueable, SerializesModels;
    public $data;
    public $orderdetails;
    public $sms;
    /**
     * Create a new message instance.
     *
     * @return void
     */
    public function __construct($sms=null,$orderdata,$data)
    {
        $this->sms = $sms;
        $this->orderdetails = $orderdata;
        $this->data = $data;
    }

    /**
     * Build the message.
     *
     * @return $this
     */
    public function build()
    {
        return $this->view('admin.email.invoice');
    }
}
