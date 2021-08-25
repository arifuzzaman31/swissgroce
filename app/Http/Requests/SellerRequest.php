<?php

namespace App\Http\Requests;

use Illuminate\Foundation\Http\FormRequest;

class SellerRequest extends FormRequest
{
    /**
     * Determine if the user is authorized to make this request.
     *
     * @return bool
     */
    public function authorize()
    {
        return true;
    }

    /**
     * Get the validation rules that apply to the request.
     *
     * @return array
     */
    public function rules()
    {
        $rules = [
            'name'      => 'required',
            'shop_name' => 'required',
            'email'     => 'nullable|email|unique:sellers,email',
            'mobile_no' => 'required|size:11|regex:/(01)[0-9]{9}/|unique:sellers,mobile_no',
            'nid'       => 'nullable|unique:sellers,nid',
            'image'     => 'nullable|image64:jpeg,png,gif,jpg,webp,bmp',
            'shop_logo' => 'nullable|image64:jpeg,png,gif,jpg,webp,bmp',
            'password'  => 'required|confirmed',
        ];

        return $rules;
    }

    public function message()
    {
        return [
            'mobile_no.regex' => 'Please enter valid bangladeshi phone number',
        ];
    }
}
