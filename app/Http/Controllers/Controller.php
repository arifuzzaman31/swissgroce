<?php

namespace App\Http\Controllers;

use Illuminate\Foundation\Auth\Access\AuthorizesRequests;
use Illuminate\Foundation\Bus\DispatchesJobs;
use Illuminate\Foundation\Validation\ValidatesRequests;
use Illuminate\Routing\Controller as BaseController;

class Controller extends BaseController
{
    use AuthorizesRequests, DispatchesJobs, ValidatesRequests;

    protected function failedValidation(\Illuminate\Contracts\Validation\Validator $validator)
    {

        throw new \Illuminate\Validation\ValidationException(response()->json($validator->errors(), 422));
    }

    public function returnSuccess($message = 'Task Successfull Done')
    {
        return response()->json(['status' => 'success', 'message' => $message], 200);
    }
    public function returnError($message = 'Some error occured')
    {
        return response()->json(['status' => 'error', 'message' => $message], 401);
    }
}
