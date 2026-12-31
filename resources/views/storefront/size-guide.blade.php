{{-- Size Guide: halaman sendiri. Data tabel dari SizeGuideController::TABLES. --}}
@extends('layouts.app', ['layout' => [
    'title'        => 'Size Guide',
    'description'  => 'Find your ' . Brand::NAME . ' size: how to measure your feet and EU 37–45 conversion table (US / UK / CM).',
    'css'          => ['assets/css/pages.css'],
    'bodyClass'    => 'page-size-guide',
    'searchAction' => url('shop'),
]])

@section('content')
  <main class="page-main">
    <article class="doc-body doc-body--wide">
      <header class="doc-head reveal">
        <p class="doc-eyebrow">Size</p>
        <h1 class="doc-title">Size Guide</h1>
      </header>

      <section class="doc-group reveal" aria-labelledby="sg-measure">
        <h2 class="doc-eyebrow" id="sg-measure">How to measure</h2>
        <div class="measure">
          <div class="measure__steps">
            <ol class="doc-steps">
          <li>Wear the socks you normally wear with your shoes.</li>
          <li>Stand upright on a flat surface with your heel against a wall.</li>
          <li>Measure from the back of your heel to the tip of your longest toe.</li>
          <li>Measure both feet and use the longer one as your size.</li>
            </ol>
          </div>
          <figure class="measure__fig">
            <svg viewBox="0 0 520 310" role="img" aria-labelledby="footTitle footDesc" fill="none" stroke="currentColor" stroke-width="1.5" stroke-linecap="round" stroke-linejoin="round">
              <title id="footTitle">How to measure your foot</title>
              <desc id="footDesc">A foot seen from the side. Dashed lines mark the back of the heel and the tip of the longest toe, and an arrow between them shows the foot length.</desc>
              <!-- kaki, tampak samping -->
              <path d="M140 22C139 60 134 92 134 112C134 146 98 166 93 204C91 224 102 234 124 234C190 238 250 222 310 227C352 231 392 236 420 232C442 229 448 214 437 206C429 200 412 197 392 195C350 186 300 160 264 128C247 113 245 90 247 22"/>
              <line x1="140" y1="22" x2="247" y2="22"/>
              <path d="M172 122C166 142 174 158 192 162" opacity=".7"/>
              <path d="M184 208C226 218 268 210 304 216" opacity=".7"/>
              <ellipse cx="425" cy="209" rx="9" ry="6.5" opacity=".7"/>
              <!-- garis bantu + panah -->
              <g stroke-width="1" stroke-dasharray="4 4"><line x1="93" y1="150" x2="93" y2="262"/><line x1="447" y1="150" x2="447" y2="262"/></g>
              <line x1="93" y1="258" x2="447" y2="258"/>
              <path d="M104 252L93 258L104 264M436 252L447 258L436 264"/>
              <g fill="currentColor" stroke="none" font-size="11" letter-spacing=".08em" text-anchor="middle">
                <text x="93" y="142" opacity=".7">HEEL</text>
                <text x="447" y="142" opacity=".7">LONGEST TOE</text>
                <text x="270" y="288">FOOT LENGTH (CM)</text>
              </g>
            </svg>
          </figure>
        </div>
      </section>

      <section class="doc-group reveal" aria-labelledby="sg-between">
        <h2 class="doc-eyebrow" id="sg-between">In between sizes?</h2>
        <p class="doc-text">For a snug fit, go one size down. For a roomier fit, go one size up.</p>
      </section>

      @foreach ($tables as $name => $rows)
      <section class="doc-group reveal" aria-labelledby="sg-{{ Str::slug($name) }}">
        <h2 class="doc-eyebrow" id="sg-{{ Str::slug($name) }}">{{ $name }}</h2>
        <div class="size-table" role="region" aria-label="{{ $name }} size chart" tabindex="0">
          <table>
            <tbody>
              @foreach ($rows as $label => $values)
              <tr>
                <th scope="row">{{ $label }}</th>
                @foreach ($values as $v)<td>{{ $v }}</td>@endforeach
              </tr>
              @endforeach
            </tbody>
          </table>
        </div>
      </section>
      @endforeach

      <p class="doc-text reveal">The chart applies to both Girl and Men. Sizes are a general guide and can vary slightly by style. Still unsure? <a href="{{ url('contact') }}">Contact us</a> and we’ll help you pick.</p>
    </article>
  </main>
@endsection
