<?php

declare(strict_types=1);

namespace App\Support;

/**
 * Identitas brand — satu-satunya tempat nama/logo Volbeat didefinisikan.
 * (dulu includes/brand.php: konstanta BRAND_* + brandAboutCopy())
 *
 * Di Blade tersedia lewat alias `Brand` (config/app.php), mis. {{ Brand::NAME }}.
 */
final class Brand
{
    public const NAME = 'Volbeat';

    public const URL = 'https://volbeat.co';   // domain utama, dipakai canonical, sitemap, JSON-LD

    public const LOGO = 'assets/images/volbeat-logo.png';   // hitam, transparan

    public const ICON = 'assets/images/volbeat-icon.png';

    public const MARK = 'assets/images/volbeat-logo.png';   // wordmark hitam, transparan (navbar + loader; di-invert putih di atas hero)

    // Isi dengan URL profil Instagram brand; kosong = ikon Instagram disembunyikan di footer.
    public const INSTAGRAM = 'https://www.instagram.com/volbeat.id/';

    public const WHATSAPP = 'https://wa.me/6282197404484';

    // Alamat email kontak (halaman Contact Us). Kosong = kartu email disembunyikan.
    public const EMAIL = 'info@volbeat.co';

    // Kotak newsletter di footer (kirim ke /newsletter). false = disembunyikan.
    public const NEWSLETTER = true;

    /**
     * Teks "about" brand untuk halaman About dan llms.txt.
     * Baris pertama jadi judul; sisanya paragraf. Teks asli dari brand belum ada, jadi baru nama saja.
     *
     * @return string[]
     */
    public static function aboutCopy(): array
    {
        return [
            self::NAME,
        ];
    }
}
