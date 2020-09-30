<?php

namespace App\Http\Middleware;

use App\Model\Setting\InstalltionSetting;
use Closure;
use Illuminate\Http\Request;

class CodecanyonMiddleware
{
    /**
     * Handle an incoming request.
     *
     * @param  \Illuminate\Http\Request  $request
     * @param  \Closure  $next
     * @return mixed
     */
    public function handle(Request $request, Closure $next)
    {
        $setting = InstalltionSetting::orderBy('id', 'desc')->first();

        if ($setting) {
            return $next($request);
        }

        return redirect()->route('purchase.code');
        // return "You Are Not Verified";

    }
}
