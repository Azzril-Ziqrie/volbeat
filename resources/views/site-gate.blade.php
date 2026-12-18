{{--
  Halaman site gate: animasi loading screen (tulisan Volbeat + garis) berulang terus, form password di pojok kanan bawah.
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
      position: relative; overflow: hidden; background: #dcdcd9; color: #111;
      font: 13px/1.5 'Helvetica Now Text','Helvetica Neue',Helvetica,Arial,sans-serif;
      -webkit-font-smoothing: antialiased;
    }

    .soon { position: fixed; inset: 0; z-index: 1; display: grid; place-items: center; pointer-events: none; }
    .loop { display: grid; justify-items: center; gap: 22px; margin-top: -4vh; }
    .loop-word { display: block; width: clamp(180px, 26vw, 320px); height: auto; clip-path: inset(0 100% 0 0); animation: lpWord 6.6s cubic-bezier(.65, 0, .35, 1) infinite; }
    .loop-line { position: relative; width: clamp(120px, 14vw, 180px); height: 1px; background: rgba(0, 0, 0, .12); overflow: hidden; }
    .loop-line::after { content: ''; position: absolute; inset: 0; background: #111; transform: scaleX(0); transform-origin: left center; animation: lpLine 6.6s cubic-bezier(.65, 0, .35, 1) infinite; }
    /* Urutan satu putaran (6.6s): 0-20% Volbeat terbuka & garis terisi -> 24-38% 'Coming soon' terbuka kiri->kanan (gerakan sama) -> tahan -> 82-95% keduanya menutup ke kanan & garis habis -> ulang */
    .soon-text { margin: 0; font-size: 12px; font-weight: 500; letter-spacing: .32em; text-transform: uppercase; text-indent: .32em; }
    .typed { display: block; clip-path: inset(0 100% 0 0); animation: lpSoon 6.6s cubic-bezier(.65, 0, .35, 1) infinite; }
    @keyframes lpSoon { 0%, 24% { clip-path: inset(0 100% 0 0); } 38%, 82% { clip-path: inset(0 0 0 0); } 95%, 100% { clip-path: inset(0 0 0 100%); } }
    @keyframes lpWord { 0% { clip-path: inset(0 100% 0 0); } 20%, 82% { clip-path: inset(0 0 0 0); } 95%, 100% { clip-path: inset(0 0 0 100%); } }
    @keyframes lpLine { 0% { transform: scaleX(0); transform-origin: left center; } 22%, 40% { transform: scaleX(1); transform-origin: left center; } 82% { transform: scaleX(1); transform-origin: right center; } 95%, 100% { transform: scaleX(0); transform-origin: right center; } }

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
    @media (prefers-reduced-motion: reduce) { .typed { animation: none; clip-path: none; } .loop-word { animation: none; clip-path: none; } .loop-line::after { animation: none; transform: scaleX(1); } .shake { animation: none; } .lock button { transition: none; } }
  </style>
</head>
<body>
  <main class="soon" role="status" aria-label="Loading">
    <div class="loop">
      <img src="{{ asset(Brand::LOGO) }}" alt="Volbeat" class="loop-word">
      <div class="loop-line" aria-hidden="true"></div>
      <h1 class="soon-text" aria-label="Coming soon"><span class="typed" aria-hidden="true">Coming soon</span></h1>
    </div>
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

</body>
</html>
