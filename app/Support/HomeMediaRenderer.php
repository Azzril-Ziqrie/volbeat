<?php

declare(strict_types=1);

namespace App\Support;

/**
 * Satu baris foto / GIF di homepage (di bawah hero dan di bawah produk), diatur dari admin
 * (/admin/dashboard-home-media). (dulu konstanta + render*() di includes/home_media.php)
 * Data: App\Actions\HomeMedia\FetchHomeMedia.
 */
final readonly class HomeMediaRenderer
{
    public const PLACEMENTS = [
        'top' => 'Above products',
        'bottom' => 'Below products',
        'journal' => 'Journal (16:9 landscape)',
        'community' => 'Community (between products)',
    ];

    /** Kartu foto + nama + @username di antara dua blok produk (pengaturan: App\Support\CommunityRules). */
    public const COMMUNITY_PLACEMENT = 'community';

    /** Foto penempatan 'journal' selalu landscape 16:9; admin memotong tengah saat upload. */
    public const JOURNAL_PLACEMENT = 'journal';

    public const JOURNAL_ASPECT = 16 / 9;

    /** Sementara: banner Journal tampil gambar saja. Set true untuk memunculkan lagi teks dari dashboard. */
    public const JOURNAL_SHOW_TEXT = false;

    /** GIF animasi ditata sama seperti video. */
    private const VIDEO_EXTENSION = 'gif';

    public static function isVideoItem(array $item): bool
    {
        $media = (string) $item['media'];

        return MediaFiles::isVideo($media) || strtolower(pathinfo($media, PATHINFO_EXTENSION)) === self::VIDEO_EXTENSION;
    }

    /** ID video (MP4/WEBM/GIF) pertama dari urutan baris-baris homepage; hanya video ini yang diberi teks brand. */
    public static function firstVideoId(array ...$rows): ?int
    {
        foreach ($rows as $items) {
            foreach ($items as $item) {
                if (self::isVideoItem($item)) {
                    return (int) $item['id'];
                }
            }
        }

        return null;
    }

    public function videoCaption(array $item): string
    {
        $title = (string) $item['title'];
        $text = (string) $item['subtitle'];
        if ($title === '' && $text === '') {
            return '';
        }

        return '<figcaption>'
            .($title !== '' ? '<span class="media-title">'.esc($title).'</span>' : '')
            .($text !== '' ? '<span class="media-text">'.esc($text).'</span>' : '')
            .'</figcaption>';
    }

    public function item(array $item, string $fallbackAlt, string $priority = 'auto', bool $brandCaption = false): string
    {
        $alt = esc($item['title'] ?: $fallbackAlt);
        $dims = ($item['width'] && $item['height'])
            ? ' width="'.(int) $item['width'].'" height="'.(int) $item['height'].'"'
            : '';

        // Eager: gambar di baris geser yang di luar layar tidak boleh menunggu lazy-load (Safari/iOS sering tidak memuatnya).
        // Tanpa judul/subjudul dari admin tidak ada teks di atas media (jadi juga tanpa gradasi).
        $brandCaption = $brandCaption && ($item['title'] || $item['subtitle']);
        $classes = 'media-item'.(self::isVideoItem($item) ? ' is-video' : '').($brandCaption ? ' has-overlay' : '');
        $html = '<figure class="'.$classes.'">';
        $html .= MediaFiles::isVideo((string) $item['media'])
            ? '<video src="'.esc($item['media']).'" aria-label="'.$alt.'" autoplay muted loop playsinline preload="metadata"></video>'
            : '<img src="'.esc($item['media']).'" alt="'.$alt.'"'.$dims.' loading="eager" decoding="async" fetchpriority="'.esc($priority).'">';
        if ($brandCaption) {
            $html .= $this->videoCaption($item);
        } elseif ($item['title'] || $item['subtitle']) {
            $html .= '<figcaption>';
            if ($item['title']) {
                $html .= '<span class="media-title">'.esc($item['title']).'</span>';
            }
            if ($item['subtitle']) {
                $html .= '<span class="media-sub">'.esc($item['subtitle']).'</span>';
            }
            $html .= '</figcaption>';
        }
        $html .= '</figure>';

        // Caption brand punya link sendiri; jangan bungkus <a> di dalam <a>.
        if (! empty($item['link']) && ! $brandCaption) {
            $html = '<a class="media-link" href="'.esc($item['link']).'">'.$html.'</a>';
        }

        return $html;
    }

    /** Satu baris foto/GIF yang bisa digeser. Kosong kalau tidak ada item. (dulu renderHomeMedia()) */
    public function render(array $items, string $fallbackAlt, string $priority = 'auto', ?int $brandCaptionId = null): string
    {
        if (! $items) {
            return '';
        }
        $html = '<div class="media-strip">';
        foreach ($items as $item) {
            $html .= $this->item($item, $fallbackAlt, $priority, (int) $item['id'] === $brandCaptionId);
        }

        return $html.'</div>';
    }
}
