<?php

namespace App\Repository;

use App\Http\Resources\sellerResource;
use App\Seller;

class SellerRepository
{

    // getFrontseller()
    /*
     *@no_paginate = without pagination
     *only_take =  will take this amount
     */
    public function getSeller($data)
    {
        $per_page = 10;
        if ($data['per_page']) {
            $per_page = $data['per_page'];
        }
        $search_keyword = $data['keyword'];
        $seller         = Seller::orderBy('updated_at', 'desc');

        if ($data['is_verified'] != '') {
            $seller->where('is_verified', '=', $data['is_verified']);
        }
        if ($data['status'] != '') {
            $seller->where('status', '=', $data['status']);
        }

        if ($search_keyword != '') {
            // this three field  or combination doing a and comibination with all other combination in upper
            $seller->where(function ($query) use ($search_keyword) {
                $query->where('seller_name', 'LIKE', '%' . $search_keyword . '%')
                    ->orWhere('shop_name', 'LIKE', '%' . $search_keyword . '%')
                    ->orWhere('mobile_no', 'LIKE', '%' . $search_keyword . '%')
                    ->orWhere('nid', 'LIKE', '%' . $search_keyword . '%')
                    ->orWhere('email', 'LIKE', '%' . $search_keyword . '%');
            });
        }
        if ($data['no_paginate']) {

            if ($data['take_only']) {
                $seller->take($data['take_only']);
            }

            $seller = $seller->get();

        } else {
            $seller = $seller->paginate($per_page);
        }

        return SellerResource::collection($seller);
    }

}
