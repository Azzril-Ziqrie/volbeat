{{-- Beranda (dulu index.php). Data: App\Actions\Storefront\BuildHomePage. --}}
@use('App\Actions\Storefront\BuildHomePage')
@extends('layouts.app', ['layout' => [
    'description'  => Brand::NAME . ' — ' . Brand::TAGLINE,
    'image'        => $heroPoster,
    'css'          => ['assets/css/home.css'],
    'currencyGate' => $gate,
    'bodyClass'    => 'home' . ($announce ? ' has-announce' : ''),
    'overlay'      => true,  // header transparan di atas banner, solid setelah scroll
    'searchAction' => url('/'),
    'categoryBase' => url('/'),
    'search'       => $search,
    'category'     => $category,
    'loader'       => !$isFiltered, // loading screen logo hanya di beranda, bukan saat filter kategori/pencarian
    'scripts'      => ['assets/js/home.js', 'assets/js/live-filter.js'],
    'modules'      => ['assets/js/logo-bg.js'],
]])

@section('head')
  <script type="application/ld+json">{!! json_encode($jsonLd, JSON_UNESCAPED_SLASHES | JSON_HEX_TAG) !!}</script>
@endsection

@section('before_navbar')
@include('partials.announcement', ['announce' => $announce])
@if ($paymentUploaded)
  <div id="paymentPopup" class="modal modal--open" role="dialog" aria-modal="true" aria-labelledby="paymentPopupTitle">
    <div class="modal-backdrop"></div>
    <div class="modal-dialog">
      <button type="button" class="modal-close" id="closePaymentPopup" aria-label="Close">×</button>
      <div class="modal-eyebrow"><img src="{{ asset(Brand::LOGO) }}" alt="{{ Brand::NAME }}"></div>
      <h2 class="modal-title" id="paymentPopupTitle">Invoice sent to your email</h2>
      <p class="modal-text">Your payment was received. The invoice is on its way to your inbox and your order is now being processed.</p>
      @if ($orderUploaded !== '')
        <div class="modal-meta"><span>Order number</span><strong>{{ $orderUploaded }}</strong></div>
      @endif
      <div class="modal-actions">
        <button type="button" id="closePaymentPopupSecondary" class="button">Continue shopping</button>
      </div>
    </div>
  </div>
@endif
@endsection

@section('content')
  <div id="logoBg" aria-hidden="true"></div>
  <main class="home-main">
    {{-- Hero: logo 3D (latar tetap #logoBg, lihat assets/js/logo-bg.js). Slideshow banner dihapus. --}}
    <section class="hero hero--3d" aria-label="{{ Brand::NAME }}">
      <h1 class="sr-only">{{ Brand::NAME }}</h1>
    </section>

    @if ($journal)
      @include('partials.home_journal', ['journal' => $journal])
    @endif

    {{-- tulisan berjalan di bawah banner --}}
    <div class="brand-ticker" aria-hidden="true">
      <div class="brand-ticker__track">
        @for ($i = 0; $i < 16; $i++)<span>VOLBEAT // VOLBEAT</span>@endfor
      </div>
    </div>

    @if ($mediaTop)
    <section class="media" aria-label="Highlights">{!! $mediaTop !!}</section>
    @endif

    <div class="category-bar">
      <nav class="category-nav" aria-label="Categories">
        <a href="{{ url('/') }}/#products" class="{{ !$isFiltered ? 'active' : '' }}">Shop all</a>
        @foreach (array_filter($categories, static fn (array $c): bool => !empty($c['show_in_bar'])) as $cat)
          <a href="{{ url('/') }}/?category={{ urlencode((string) $cat['slug']) }}#products" class="{{ $category === (string) $cat['slug'] ? 'active' : '' }}">{{ sentenceCase((string) $cat['name']) }}</a>
        @endforeach
      </nav>
    </div>

    <section class="shelf" id="products" aria-label="Products">
      <div class="shelf-head">
        @if ($isFiltered)
          <div class="shelf-title">
            @if ($category !== '')Category: {{ BuildHomePage::slugToLabel($category) }}@endif
            @if ($search !== ''){{ $category !== '' ? ' · ' : '' }}Search: {{ strtoupper($search) }}@endif
            — <a class="link-u" href="{{ url('/') }}">Clear</a>
          </div>
        @else
          <div class="shelf-title">Products ({{ count($products) }})</div>
        @endif
      </div>

      @if (!$products)
        <p class="empty-text">
          @if ($isFiltered)
            No products found{!! $search !== '' ? ' matching “' . e($search) . '”' : '' !!}{!! $category !== '' ? ' in ' . e(BuildHomePage::slugToLabel($category)) : '' !!}.
          @else
            No products yet.
          @endif
        </p>
      @elseif ($productsBefore)
        {{-- beranda: satu baris yang digeser; hasil filter/pencarian: grid --}}
        <div class="product-grid">
          @foreach ($productsBefore as $product)
            {!! renderProductCard($product) !!}
          @endforeach
        </div>
      @endif
    </section>

    @include('partials.announcement', ['announce' => $communityAnnounce, 'inline' => true])

    @if ($community)
      @include('partials.home_community', ['community' => $community, 'title' => $communityTitle])

      @if ($productsAfter)
      <section class="shelf" aria-label="More products">
        <div class="product-grid">
          @foreach ($productsAfter as $product)
            {!! renderProductCard($product) !!}
          @endforeach
        </div>
      </section>
      @endif
    @endif

    @if ($mediaBottom)
    <section class="media media--bottom" aria-label="More">{!! $mediaBottom !!}</section>
    @endif
  </main>
@endsection

@section('scripts')
@if ($notFound)
  <script>
    // Halaman yang diketik tidak ada: beri tahu sekali, lalu bersihkan ?notfound dari URL supaya refresh tidak mengulang.
    Site.showToast('That page doesn’t exist, so we brought you home.');
    history.replaceState(null, '', location.pathname + location.search.replace(/[?&]notfound=1/, '').replace(/^&/, '?') + location.hash);
  </script>
@endif
@endsection
