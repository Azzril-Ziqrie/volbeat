<?php

declare(strict_types=1);

namespace App\Actions\Checkout;

/** Nomor order: VOLBEAT-YYYYMMDD-XXXXXXXX (8 heksadesimal acak, huruf besar). (dulu makeOrderNumber()) */
final readonly class GenerateOrderNumber
{
    private const PREFIX = 'VOLBEAT-';

    public function handle(): string
    {
        return self::PREFIX . date('Ymd') . '-' . strtoupper(substr(bin2hex(random_bytes(4)), 0, 8));
    }
}
