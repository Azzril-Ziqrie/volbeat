<?php

declare(strict_types=1);

namespace App\Http\Controllers\Storefront;

use Illuminate\Contracts\View\View;

/** GET /size-guide: panduan ukuran sepatu (cara mengukur + tabel konversi US / EU / CM). */
final readonly class SizeGuideController
{
    /** Tabel konversi umum (EU 37-44, berlaku untuk Girl dan Men). Ganti angkanya di sini kalau brand punya chart sendiri. */
    private const TABLES = [
        'EU 37 – 44' => [
            'EU'       => ['37', '38', '39', '40', '41', '42', '43', '44'],
            'US Men'   => ['4.5', '5.5', '6.5', '7', '8', '9', '10', '11'],
            'US Women' => ['6', '7', '8', '8.5', '9.5', '10.5', '11.5', '12.5'],
            'CM'       => ['23.5', '24', '24.5', '25', '26', '26.5', '27.5', '28'],
        ],
    ];

    public function __invoke(): View
    {
        return view('storefront.size-guide', ['tables' => self::TABLES]);
    }
}
