<?php

namespace App\Http\Controllers;

use App\AllStatic;
use App\Http\Requests\SellerRequest;
use App\Http\Resources\SellerResource;
use App\Model\OTP;
use App\Repository\SellerRepository;
use App\Seller;
use App\Shop;
use App\Sms\AdnSms;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Auth;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Hash;
use Illuminate\Support\Facades\Storage;
use Illuminate\Support\Facades\Validator;
use Intervention\Image\Facades\Image;
use Throwable;

class SellerController extends Controller
{

    private $sellerRepo;

    public function __construct(SellerRepository $sellerRepo)
    {
        $this->sellerRepo = $sellerRepo;
    }
    /**
     * Display a listing of the resource.
     *
     * @return \Illuminate\Http\Response
     */
    public function index()
    {
        return view('admin.seller.seller');
    }

    public function pendingSeller()
    {
        return view('admin.seller.pending_seller');
    }

    public function sellerList(Request $request)
    {

        return $this->sellerRepo->getSeller($request);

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
    // front end
    public function store(SellerRequest $request)
    {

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
            return $this->returnSuccess('We Have Sent you a otp code please verify your account');

        } catch (Throwable $th) {
            $this->returnError($th->getMessage());
        }

    }

    // store after verification

    public function verify(SellerRequest $request)
    {

        $request->validate([
            'otp_code' => 'required|size:4',
        ]);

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

                $trade_licence = $request->get('trade_licence');
                if ($trade_licence) {

                    $licenceExt      = explode('/', explode(':', substr($trade_licence, 0, strpos($trade_licence, ';')))[1])[1];
                    $licenceFileName = uniqid() . '.' . $licenceExt;

                    $trade_licence_image = Image::make($trade_licence)->resize(null, 100, function ($constraint) {
                        $constraint->aspectRatio();
                        $constraint->upsize();
                    })->encode($licenceExt, 70);

                    Storage::disk(currentFileSystem())->put('seller/licence/' . $licenceFileName, $trade_licence_image);

                    $seller->trade_licence_file = $licenceFileName;
                    $shop->trade_licence_file   = $licenceFileName;
                }

                $seller->save();
                $shop->shop_name    = $request->shop_name;
                $shop->seller_id    = $seller->id;
                $shop->shop_address = $request->address;
                $shop->save();
            } else {
                return $this->returnError('invalid or expired otp code');
            }
            DB::commit();
            // $token = $seller->createToken('sellerToken')->accessToken;
            return $this->returnSuccess('Your Registration Successfull We Will Verify you soon stay with us');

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
                if ($seller->is_verified == 0) {

                    return $this->returnError('Your account is not verfied yet stay with us');
                }
                if ($seller->status == 0) {
                    return $this->returnError('Your account is temporary blocked');
                }
                if (Hash::check($request->password, $seller->password)) {
                    $seller = new SellerResource($seller);
                    $token  = $seller->createToken('sellerToken')->accessToken;
                    return response()->json(['status' => 'success', 'token' => $token, 'user' => $seller, 'message' => 'Seller Session Started'], 200);
                }
                return $this->returnError('wrong credentials');

            }
            return $this->returnError('No account found with this number');

        } catch (Throwable $th) {
            return $this->returnError($th->getMessage());

        }

    }

    public function getSeller()
    {
        $seller        = auth()->guard('seller')->user();
        return $seller = new SellerResource($seller);
    }

    public function sellerApprove($id)
    {
        try {
            $seller              = Seller::find($id);
            $seller->is_verified = 1;
            $seller->update();
            return $this->returnSuccess('Seller Successfully Verified!');
        } catch (Throwable $th) {
            return $this->returnError($th->getMessage());
        }

    }

    public function sellerStatus(Request $request, $id)
    {
        try
        {
            $seller         = Seller::find($id);
            $seller->status = $request->status;
            $seller->update();
            if ($request->status == AllStatic::$active) {
                return $this->returnSuccess('Seller Activated!');
            } else {
                return $this->returnSuccess('Seller Deactivated!');
            }

        } catch (Throwable $th) {
            return $this->returnError($th->getMessage());
        }
    }

    public function logout()
    {
        try
        {
            Auth::guard('seller')->logout();
            $this->returnSuccess('Seller Successfully logout');
        } catch (Throwable $th) {
            $this->returnError($th->getMessage());
        }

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
