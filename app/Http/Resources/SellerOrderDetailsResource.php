<?php

namespace App\Http\Resources;

use Illuminate\Http\Resources\Json\JsonResource;
use App\Http\Resources\Product\BrandResource;
use App\Http\Resources\Product\CategoryResource;
use App\Http\Resources\Product\SubCategoryResource;
use App\Http\Resources\Product\ProductResource;
use App\Http\Resources\SellerResource;

class SellerOrderDetailsResource extends JsonResource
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
            'order_id'             => $this->order_id,
            'order'                => $this->whenLoaded('order'),
            'seller_id'            => $this->seller_id,
            'seller'               => new SellerResource($this->whenLoaded('seller')),
            'category_id'          => $this->category_id,
            'category'             => new CategoryResource($this->whenLoaded('category')),
            'sub_category_id'      => $this->sub_category_id,
            'sub_category'         => new SubCategoryResource($this->whenLoaded('sub_category')),
            'sub_sub_category_id'  => $this->sub_sub_category_id,
            'brand_id'             => $this->brand_id,
            'brand'                => new BrandResource($this->whenLoaded('brand')),
            'product_id'           => $this->product_id,
            'product'              => new ProductResource($this->whenLoaded('product')),
            'color_id'             => $this->color_id,
            'color'                => $this->whenLoaded('color'),
            'size_id'              => $this->size_id,
            'size'                 => $this->whenLoaded('size'),
            'user_id'              => $this->user_id,
            'user'                 => $this->whenLoaded('user'),
            'quantity'             => $this->quantity,
            'selling_price'        => $this->selling_price,
            'seller_commision_percentage' => $this->seller_commision_percentage,
            'seller_commision_amount'     => $this->seller_commision_amount,
            'price_after_commision'       => $this->price_after_commision,
            'buying_price'                => $this->buying_price,
            'total_buying_price'          => $this->total_buying_price,
            'total_selling_price'         => $this->total_selling_price,
            'unit_discount'               => $this->unit_discount,
            'total_discount'              => $this->total_discount,
            'status'                      => $this->status,
            'status_text'                 => getOrderStatus($this->status),
            'created_at'                  => $this->created_at,
            'updated_at'                  => $this->updated_at,
        ];
    }
}
