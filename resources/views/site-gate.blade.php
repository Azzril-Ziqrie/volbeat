{{--
  Halaman site gate: "Coming soon" dengan logo 3D berputar sebagai latar, form password di pojok kanan bawah.
  Setelah password benar: pilih Storefront / Admin (tautan kecil di pojok kanan bawah).
  Dirender oleh App\Http\Middleware\SiteGate. Variabel: $siteLock (GetSiteLockSettings), $unlocked (bool), $lockError (bool).
--}}
<!doctype html>
<html lang="en">
<head>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <meta name="robots" content="noindex, nofollow">
  <title>Volbeat — Coming soon</title>
  <link rel="icon" type="image/png" href="{{ asset(Brand::ICON) }}">
  <link rel="preload" href="{{ asset('assets/fonts/HelveticaNowText-Regular.woff2') }}" as="font" type="font/woff2" crossorigin>
  <link rel="stylesheet" href="{{ asset('assets/css/fonts.css') }}">
  <style>
    * { box-sizing: border-box; }
    html, body { height: 100%; margin: 0; }
    body {
      position: relative; overflow: hidden; background: #fff; color: #111;
      font: 13px/1.5 'Helvetica Now Text','Helvetica Neue',Helvetica,Arial,sans-serif;
      -webkit-font-smoothing: antialiased;
    }
    #logoBg { position: fixed; inset: 0; z-index: 0; pointer-events: none; }
    #logoBg canvas { display: block; width: 100%; height: 100%; }

    .soon {
      position: fixed; left: 0; right: 0; bottom: clamp(88px, 17vh, 170px); z-index: 1;
      text-align: center; pointer-events: none;
    }
    .soon h1 { margin: 0; font-size: 12px; font-weight: 500; letter-spacing: .32em; text-transform: uppercase; text-indent: .32em; }
    .caret { display: inline-block; width: 1px; height: 1.05em; margin-left: .22em; vertical-align: -.16em; background: currentColor; animation: blink 1.05s steps(1) infinite; }
    @keyframes blink { 50% { opacity: 0; } }
    .soon p { margin: 10px 0 0; font-size: 13px; color: #6b6b6b; }

    .corner {
      position: fixed; right: max(20px, env(safe-area-inset-right)); bottom: max(20px, env(safe-area-inset-bottom)); z-index: 2;
      display: grid; justify-items: end; gap: 8px;
    }
    .lock { display: flex; align-items: center; border-bottom: 1px solid #111; transition: border-color .2s; }
    .lock:focus-within { border-bottom-width: 2px; margin-bottom: -1px; }
    .lock input {
      width: 168px; height: 40px; padding: 0 4px; border: 0; border-radius: 0; background: transparent;
      font: inherit; font-size: 16px; /* 16px: iOS tidak ikut zoom saat fokus */ letter-spacing: .04em; color: inherit; outline: 0;
    }
    .lock input::placeholder { color: #8a8a8a; letter-spacing: .02em; }
    .lock button {
      width: 40px; height: 40px; display: grid; place-items: center; border: 0; background: transparent; color: inherit; cursor: pointer;
      transition: transform .2s ease, opacity .2s;
    }
    .lock button:hover { transform: translateX(3px); }
    .lock button:active { opacity: .5; }
    .lock button:focus-visible { outline: 2px solid #111; outline-offset: -4px; }
    .lock svg { width: 18px; height: 18px; fill: none; stroke: currentColor; stroke-width: 1.6; stroke-linecap: round; stroke-linejoin: round; }
    .shake { animation: shake .4s ease; }
    @keyframes shake { 20%, 60% { transform: translateX(-6px); } 40%, 80% { transform: translateX(6px); } }
    .err { font-size: 12px; color: #b3261e; }

    .go { display: grid; gap: 2px; justify-items: end; }
    .go a { display: inline-flex; align-items: center; gap: 8px; padding: 10px 0; color: inherit; text-decoration: none; font-size: 13px; letter-spacing: .04em; }
    .go a:hover { opacity: .55; }
    .go a:focus-visible { outline: 2px solid #111; outline-offset: 4px; }
    .go svg { width: 14px; height: 14px; fill: none; stroke: currentColor; stroke-width: 1.8; stroke-linecap: round; stroke-linejoin: round; }

    @media (max-width: 560px) {
      .corner { left: 20px; justify-items: stretch; }
      .lock input { width: 100%; flex: 1; }
      .go { justify-items: end; }
    }
    @media (prefers-reduced-motion: reduce) { .caret { animation: none; } .shake { animation: none; } .lock button { transition: none; } }
  </style>
</head>
<body>
  <div id="logoBg" data-fill=".36" aria-hidden="true"></div>

  <main class="soon">
    <h1 aria-label="Coming soon"><span id="typed" aria-hidden="true">Coming soon</span><span class="caret" aria-hidden="true"></span></h1>
    @if ($siteLock['message'] !== '')<p>{{ $siteLock['message'] }}</p>@endif
  </main>

  <div class="corner">
@if (!$unlocked)
    <form method="post" autocomplete="off" class="lock{{ $lockError ? ' shake' : '' }}">
      @csrf
      <input type="password" name="site_password" placeholder="Password" required aria-label="Password"@if ($lockError) aria-invalid="true" aria-describedby="gateErr" autofocus @endif>
      <button type="submit" aria-label="Enter"><svg viewBox="0 0 24 24"><path d="M5 12h14M13 6l6 6-6 6"/></svg></button>
    </form>
    @if ($lockError)<div class="err" id="gateErr" role="alert">Wrong password. Try again.</div>@endif
@else
    <nav class="go" aria-label="Where to?">
      <a href="?enter=store">Storefront <svg viewBox="0 0 24 24"><path d="M9 6l6 6-6 6"/></svg></a>
      <a href="{{ url('admin/dashboard') }}">Admin dashboard <svg viewBox="0 0 24 24"><path d="M9 6l6 6-6 6"/></svg></a>
    </nav>
@endif
  </div>

  <script>
  /* Ketikan: "Coming soon" diketik huruf demi huruf, kursor terus berkedip. Reduced motion / tanpa JS: teks langsung tampil. */
  (function () {
    var el = document.getElementById('typed');
    if (!el || matchMedia('(prefers-reduced-motion: reduce)').matches) return;
    var text = el.textContent, i = 0;
    el.textContent = '';
    setTimeout(function type() {
      el.textContent = text.slice(0, ++i);
      if (i < text.length) setTimeout(type, 70 + Math.random() * 90);
    }, 700);
  })();
  </script>
  <script type="module" src="{{ siteAsset('assets/js/logo-bg.js') }}"></script>
</body>
</html>
