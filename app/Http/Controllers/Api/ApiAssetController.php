<?php

namespace App\Http\Controllers\Api;

use App\AllStatic;
use App\Http\Controllers\Controller;
use App\Http\Resources\Product\CategoryResource;
use App\Http\Resources\Product\SubCategoryResource;
use App\Http\Resources\Product\SubSubCategoryResource;
use App\Model\Category;
use App\Model\SubCategory;
use App\Model\SubSubCategory;
use Illuminate\Http\Request;

class ApiAssetController extends Controller
{
    //

    public function index(Request $request)
    {

    }

    public function categoryDetails($id)
    {
        return new CategoryResource(Category::find($id));
    }

    public function subCategoryDetails($id)
    {
        return new SubCategoryResource(SubCategory::find($id));
    }
    public function subSubCategoryDetails($id)
    {
        return new SubSubCategoryResource(SubSubCategory::find($id));
    }

    public function getSubCategoryByCategory($category_id)
    {
        $subCategory = SubCategory::where('category_id', $category_id)
            ->where('status', '=', AllStatic::$active)
            ->get();

        return SubCategoryResource::collection($subCategory);
    }
    public function getSubSubCategoryBySubCategory($sub_category_id)
    {
        $subCategory = SubSubCategory::where('sub_category_id', $sub_category_id)
            ->where('status', '=', AllStatic::$active)
            ->get();

        return SubCategoryResource::collection($subCategory);
    }

    public function campaignList()
    {

    }
}
