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

    public const EST = '2018';   // tahun berdiri, tampil di halaman About

    public const TAGLINE = 'Vintage fashion from Yogyakarta.';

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
     * Teks "about" brand: dipakai bagian intro di beranda dan halaman About supaya selalu sama.
     * Baris pertama adalah pernyataan brand; sisanya paragraf pendamping.
     *
     * @return string[]
     */
    public static function aboutCopy(): array
    {
        return [
            'Vintage fashion from Yogyakarta.',
            'We started Volbeat in Yogyakarta, Indonesia, in 2018. We sell vintage clothing from leading brands and keep pace with the trends of each season.',
            'You’ll find pieces from labels you know, picked to match how people dress right now. Our racks change as the trends shift, so check back.',
            'Thousands of customers in Indonesia and around the world shop with us. We pack and ship their orders from our base in Yogyakarta.',
        ];
    }
}
