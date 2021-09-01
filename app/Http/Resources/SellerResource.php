<?php

namespace App\Http\Resources;

use Illuminate\Http\Resources\Json\JsonResource;

class SellerResource extends JsonResource
{
    /**
     * Transform the resource into an array.
     *
     * @param  \Illuminate\Http\Request  $request
     * @return array
     */
    public function toArray($request)
    {
        return [
            'id'                   => $this->id,
            'seller_name'          => $this->seller_name,
            'shop_name'            => $this->shop_name,
            'mobile_no'            => $this->mobile_no,
            'email'                => $this->email,
            'address'              => $this->address,
            'nid'                  => $this->nid,
            'shop_logo'            => $this->shop_logo ? fileBaseUrl() . '/seller/shop-logo/' . $this->shop_logo : null,
            'trade_licence'        => $this->trade_licence ? fileBaseUrl() . '/seller/licence/' . $this->trade_licence : null,
            'avatar'               => $this->avatar ? fileBaseUrl() . '/seller/avatar/' . $this->avatar : null,
            'commision_percentage' => $this->commision_percentage,
            'last_logged_in_at'    => $this->last_logged_in_at,
            'last_logged_in_at'    => $this->last_logged_in_at,
            'seller_level'         => $this->seller_level,
            'is_verified'          => $this->is_verified,
            'status'               => $this->status,
        ];
    }
}
