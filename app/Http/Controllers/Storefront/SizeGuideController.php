<?php

declare(strict_types=1);

namespace App\Http\Controllers\Storefront;

use Illuminate\Contracts\View\View;

/** GET /size-guide: panduan ukuran sepatu (cara mengukur + tabel konversi US / UK / EU / CM). */
final readonly class SizeGuideController
{
    /** Size chart Volbeat (EU 37-45, berlaku untuk Girl dan Men). Ganti angkanya di sini kalau chart berubah. */
    private const TABLES = [
        'EU 37 – 45' => [
            'US'          => ['6.5', '7', '8', '8.5', '9', '9.5', '10.5', '11', '11.5'],
            'UK'          => ['6', '6.5', '7.5', '8', '8.5', '9', '9.5', '10', '10.5'],
            'EU'          => ['37', '38', '39', '40', '41', '42', '43', '44', '45'],
            'Length (CM)' => ['24', '25', '25.5', '26', '27', '27.5', '28', '29', '29.5'],
        ],
    ];

    public function __invoke(): View
    {
        return view('storefront.size-guide', ['tables' => self::TABLES]);
    }
}
