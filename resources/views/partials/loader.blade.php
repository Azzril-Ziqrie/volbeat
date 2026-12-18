{{--
  Loading screen: tulisan Volbeat terbuka dari kiri ke kanan (wipe) sambil naik halus, garis tipis di bawahnya terisi,
  lalu layar putih terangkat ke atas (tirai) membuka halaman. Hanya untuk beranda: di-include oleh layouts.app
  bila opsi 'loader' => true. Logo = Brand::LOGO.
--}}
<style>
  #global-loader {
    position: fixed;
    inset: 0;
    z-index: 100001; /* di atas pop-up mata uang (#currencyGate, 100000): intro dulu, baru pop-up */
    display: grid;
    place-items: center;
    background: #dcdcd9;
    transition: transform .9s cubic-bezier(.76, 0, .24, 1), visibility 0s .9s;
  }
  #global-loader.hidden { transform: translateY(-100%); visibility: hidden; pointer-events: none; }

  .loader-stack { display: grid; justify-items: center; gap: 22px; transition: opacity .4s ease, transform .9s cubic-bezier(.76, 0, .24, 1); }
  #global-loader.hidden .loader-stack { opacity: 0; transform: translateY(-24px); }

  .loader-word {
    display: block;
    width: clamp(180px, 26vw, 320px);
    height: auto;
    clip-path: inset(0 100% 0 0);
    transform: translateY(14px);
    animation: ldWipe 1.1s cubic-bezier(.65, 0, .35, 1) .15s forwards;
  }
  .loader-line { position: relative; width: clamp(120px, 14vw, 180px); height: 1px; background: rgba(0, 0, 0, .12); overflow: hidden; }
  .loader-line::after {
    content: '';
    position: absolute;
    inset: 0;
    background: #111;
    transform: scaleX(0);
    transform-origin: left center;
    animation: ldFill 1.5s cubic-bezier(.65, 0, .35, 1) .3s forwards;
  }
  #global-loader.is-ready .loader-line::after { animation: none; transform: scaleX(1); transition: transform .35s ease; }

  @keyframes ldWipe { to { clip-path: inset(0 0 0 0); transform: translateY(0); } }
  @keyframes ldFill { 0% { transform: scaleX(0); } 70% { transform: scaleX(.85); } 100% { transform: scaleX(.92); } }

  /* Reduced motion: tanpa wipe & tirai — logo muncul lewat fade, lalu layar memudar. */
  @media (prefers-reduced-motion: reduce) {
    .loader-word { clip-path: none; transform: none; animation: ldFade .4s ease forwards; opacity: 0; }
    .loader-line::after { animation: none; transform: scaleX(1); }
    #global-loader.hidden { transform: none; opacity: 0; transition: opacity .25s ease, visibility 0s .25s; }
    #global-loader.hidden .loader-stack { transform: none; }
    @keyframes ldFade { to { opacity: 1; } }
  }
</style>

<div id="global-loader" role="status" aria-live="polite" aria-label="Loading">
  <div class="loader-stack">
    <img src="{{ asset(Brand::LOGO) }}" alt="" class="loader-word" decoding="sync">
    <div class="loader-line" aria-hidden="true"></div>
  </div>
</div>

<script>
(function () {
  'use strict';
  var loader = document.getElementById('global-loader');
  if (!loader) return;
  var MIN_MS = 1700, MAX_MS = 6000, start = performance.now(), done = false, ready = false;

  function hide() {
    if (done) return;
    done = true;
    clearTimeout(failsafe);
    loader.classList.add('is-ready');
    setTimeout(function () {
      loader.classList.add('hidden');
      document.documentElement.classList.add('loader-done');
      setTimeout(function () { loader.setAttribute('aria-hidden', 'true'); }, 1000);
    }, 350);
  }
  function onPageReady() {
    ready = true;
    setTimeout(hide, Math.max(0, MIN_MS - (performance.now() - start)));
  }

  var failsafe = setTimeout(hide, MAX_MS);
  if (document.readyState === 'complete') onPageReady();
  else window.addEventListener('load', onPageReady);

  // Kembali lewat tombol back (bfcache): jangan tampilkan loader lagi.
  window.addEventListener('pageshow', function (e) {
    if (e.persisted) { done = true; loader.classList.add('hidden'); }
  });
})();
</script>
