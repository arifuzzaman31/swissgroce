<?php

namespace App\Http\Controllers;

use App\Http\Resources\SellerResource;
use App\Model\OTP;
use App\Seller;
use App\Shop;
use App\Sms\AdnSms;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Hash;
use Illuminate\Support\Facades\Storage;
use Illuminate\Support\Facades\Validator;
use Intervention\Image\Facades\Image;
use Throwable;

class SellerController extends Controller
{
    /**
     * Display a listing of the resource.
     *
     * @return \Illuminate\Http\Response
     */
    public function index()
    {
        //
    }

    /**
     * Show the form for creating a new resource.
     *
     * @return \Illuminate\Http\Response
     */
    public function create()
    {
        //
    }

    /**
     * Store a newly created resource in storage.
     *
     * @param  \Illuminate\Http\Request  $request
     * @return \Illuminate\Http\Response
     */
    public function store(Request $request)
    {

        $validator = Validator::make($request->all(), [
            'name'      => 'required',
            'shop_name' => 'required',
            'email'     => 'nullable|email|unique:sellers,email',
            'mobile_no' => 'required|size:11|regex:/(01)[0-9]{9}/|unique:sellers,mobile_no',
            'nid'       => 'nullable|unique:sellers,nid',
            'image'     => 'nullable|image64:jpeg,png,gif,jpg,webp,bmp',
            'shop_logo' => 'nullable|image64:jpeg,png,gif,jpg,webp,bmp',
            'password'  => 'required|confirmed',
        ],
            [
                'mobile_no.regex' => 'Please enter valid bangladeshi phone number',
            ]);

        if ($validator->fails()) {
            return response()->json($validator->errors(), 422);
        }
        try
        {
            $code = rand(1000, 9999);

            $message = "Your OTP verfication code is: " . $code;

            AdnSms::send($request->mobile_no, $message, 'TEXT');

            $otp         = new OTP;
            $otp->code   = $code;
            $otp->phone  = $request->mobile_no;
            $otp->status = 0;
            $otp->save();

            return response()->json(['status' => 'success', 'message' => 'We Have Sent you a otp code please verify your account'], 200);

        } catch (Throwable $th) {
            return response()->json(['status' => 'error', 'message' => $th->getMessage()], 400);
        }

    }

    // store after verification

    public function verify(Request $request)
    {
        $validator = Validator::make($request->all(), [
            'name'      => 'required',
            'shop_name' => 'required',
            'email'     => 'nullable|email|unique:sellers,email',
            'mobile_no' => 'required|size:11|regex:/(01)[0-9]{9}/|unique:sellers,mobile_no',
            'otp_code'  => 'required|size:4',
            'nid'       => 'nullable|unique:sellers,nid',
            'image'     => 'nullable|image64:jpeg,png,gif,jpg,webp,bmp',
            'shop_logo' => 'nullable|image64:jpeg,png,gif,jpg,webp,bmp',
            'password'  => 'required|confirmed',
        ],
            [
                'mobile_no.regex' => 'Please enter valid bangladeshi phone number',
            ]);

        if ($validator->fails()) {
            return response()->json($validator->errors(), 422);
        }

        try {
            DB::beginTransaction();
            $verfication = codeVerfication($request->mobile_no, $request->otp_code);

            if ($verfication['verified']) {
                $seller              = new Seller;
                $shop                = new Shop;
                $seller->seller_name = $request->name;
                $seller->shop_name   = $request->shop_name;
                $seller->email       = $request->email;
                $seller->mobile_no   = $request->mobile_no;
                $seller->nid         = $request->nid;
                $seller->address     = $request->address;
                $seller->password    = Hash::make($request->password);
                $avatar              = $request->get('image');
                if ($avatar) {

                    $file_ext = explode('/', explode(':', substr($avatar, 0, strpos($avatar, ';')))[1])[1];
                    $fileName = uniqid() . '.' . $file_ext;

                    $avatar_image = Image::make($avatar)->resize(null, 100, function ($constraint) {
                        $constraint->aspectRatio();
                        $constraint->upsize();
                    })->encode($file_ext, 70);

                    Storage::disk(currentFileSystem())->put('seller/avatar/' . $fileName, $avatar_image);

                    $seller->avatar = $fileName;
                }
                $shop_logo = $request->get('shop_logo');
                if ($shop_logo) {

                    $logo_file_ext = explode('/', explode(':', substr($shop_logo, 0, strpos($shop_logo, ';')))[1])[1];
                    $logoFileName  = uniqid() . '.' . $logo_file_ext;

                    $shop_logo_image = Image::make($shop_logo)->resize(null, 100, function ($constraint) {
                        $constraint->aspectRatio();
                        $constraint->upsize();
                    })->encode($logo_file_ext, 70);

                    Storage::disk(currentFileSystem())->put('seller/shop-logo/' . $logoFileName, $shop_logo_image);

                    $seller->shop_logo = $logoFileName;
                    $shop->shop_logo   = $logoFileName;
                }

                $seller->save();
                $shop->shop_name    = $request->shop_name;
                $shop->seller_id    = $seller->id;
                $shop->shop_address = $request->address;
                $shop->save();
            } else {
                return response()->json(['status' => 'error', 'message' => 'invalid or expired otp code'], 400);
            }
            DB::commit();
            $token = $seller->createToken('sellerToken')->accessToken;
            return response()->json(['status' => 'success', 'token' => $token, 'user' => new SellerResource($seller), 'message' => 'Seller Registered'], 200);

        } catch (Throwable $th) {
            DB::rollBack();
            return response()->json(['status' => 'error', 'message' => $th->getMessage()], 400);
        }

    }

    /**
     * Display the specified resource.
     *
     * @param  \App\Seller  $seller
     * @return \Illuminate\Http\Response
     */
    public function show(Seller $seller)
    {
        //
    }

    public function login(Request $request)
    {
        $validator = Validator::make($request->all(), [
            'mobile_no' => 'required|size:11|regex:/(01)[0-9]{9}/',
            'password'  => 'required',
        ],
            [
                'mobile_no.regex' => 'Please enter valid bangladeshi phone number',
            ]);

        if ($validator->fails()) {
            return response()->json($validator->errors(), 422);
        }

        try {
            $mobile_no = $request->mobile_no;
            $seller    = Seller::where('mobile_no', '=', $mobile_no)->first();
            if ($seller) {
                if (Hash::check($request->password, $seller->password)) {
                    $seller = new SellerResource($seller);
                    $token  = $seller->createToken('sellerToken')->accessToken;
                    return response()->json(['status' => 'success', 'token' => $token, 'user' => $seller, 'message' => 'Seller Session Started'], 200);
                }
                return response()->json(['status' => 'error', 'message' => 'wrong credentials'], 401);

            }

            return response()->json(['status' => 'error', 'message' => 'No account found with this number'], 401);

        } catch (Throwable $th) {

            return response()->json(['status' => 'error', 'message' => $th->getMessage()], 400);

        }

    }

    public function getSeller()
    {
        $seller        = auth()->guard('seller')->user();
        return $seller = new SellerResource($seller);
    }

    /**
     * Show the form for editing the specified resource.
     *
     * @param  \App\Seller  $seller
     * @return \Illuminate\Http\Response
     */
    public function edit(Seller $seller)
    {
        //
    }

    /**
     * Update the specified resource in storage.
     *
     * @param  \Illuminate\Http\Request  $request
     * @param  \App\Seller  $seller
     * @return \Illuminate\Http\Response
     */
    public function update(Request $request, Seller $seller)
    {
        //
    }

    /**
     * Remove the specified resource from storage.
     *
     * @param  \App\Seller  $seller
     * @return \Illuminate\Http\Response
     */
    public function destroy(Seller $seller)
    {
        //
    }
}
