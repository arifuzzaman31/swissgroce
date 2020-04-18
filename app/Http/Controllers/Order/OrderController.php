<?php

namespace App\Http\Controllers\Order;

use App\AllStatic;
use App\Http\Controllers\Controller;
use App\Model\Order\Order;
use App\Model\Setting\ShippingArea;
use Illuminate\Http\Request;
use PDF;

// use App\Model\Setting\ShopSetting;

class OrderController extends Controller
{
    /**
     * Display a listing of the resource.
     *
     * @return \Illuminate\Http\Response
     */
    public function index()
    {

        return view('admin.order.order');
    }

    public function pdfLoad($id)
    {

        $order = Order::with(['user:id,name,email','order_details.product'])->find($id);

        // return view('admin.order.pdf.invoicepdf',['order' => $order]);
        $pdf = PDF::loadView('admin.order.pdf.invoicepdf', ['order' => $order]);

        $pdf->setPaper('A4', 'landscape');
        return $pdf->download("invoice-Pdf-" . $id . ".pdf");
    }

    public function printLoad($id)
    {

        $order = Order::with(['user:id,name,email','order_details.product'])->find($id);
        return view('admin.order.pdf.invoiceprint',['order' => $order]);
    }

    public function orderList(Request $request)
    {

        $order = Order::with(['user:id,name','shipping_area:id,city'])->orderBy('id', 'desc');

        if ($request->status != '') {
            $order->where('status', '=', $request->status);
        }

        if ($request->order_id != '') {
            $order->where('id', 'LIKE', '%' . $request->order_id . '%');
        }

        if ($request->city !='undefined') {
            $order->where('shipping_area_id', '=', $request->city);
        }

        if ($request->payment != '') {
            $order->where('payment_status', '=', $request->payment);
        }

        if ($request->user_id != '') {
            $order->where('user_id', '=', $request->user_id);
        }

        $order = $order->paginate(10);

        return $order;

    }

    public function getCity()
    {
        // return [
        //     1 => 'mohammodpur',
        //     2 => 'Kalabagam',
        //     3 => 'new market'
        // ];
        return ShippingArea::where('status',1)->get();
    }

    public function show($id)

    { 
        $order = Order::with(['user:id,name,email','order_details.product'])->find($id);

        return $order;
    }

    public function changePaymentStatus($id)
    {
        $data = Order::find($id);
        if ($data->payment_status == 1) {
            $data->payment_status = AllStatic::$inactive;
            $message = 'Order Change as  Unpaid';
        } else {
            $data->payment_status = AllStatic::$active;
            $message = 'Order Change as Paid';
        }
        $data->update();
        return response()->json(['status' => 'success', 'message' => $message]);
    }

    public function changeProcessStatus($value, $id)
    {
        $data = Order::find($id);
        $data->status = $value;
        if ($value == 3) {
            $data->delivery_date = date('Y-m-d');
        }
        $data->update();
        return response()->json(['status' => 'success', 'message' => 'Delivary status is changed!']);
    }
    /**
     * Show the form for editing the specified resource.
     *
     * @param  int  $id
     * @return \Illuminate\Http\Response
     */
    public function edit($id)
    {
        //
    }

    /**
     * Update the specified resource in storage.
     *
     * @param  \Illuminate\Http\Request  $request
     * @param  int  $id
     * @return \Illuminate\Http\Response
     */
    public function update(Request $request, $id)
    {
        //
    }

    /**
     * Remove the specified resource from storage.
     *
     * @param  int  $id
     * @return \Illuminate\Http\Response
     */
    public function destroy($id)
    {
        //
    }
}
