{{-- About (dulu about.php). Baris pertama Brand::aboutCopy() = judul; sisanya paragraf. --}}
@extends('layouts.app', ['layout' => [
    'title'        => 'About',
    'description'  => 'About ' . Brand::NAME,
    'css'          => ['assets/css/pages.css'],
    'bodyClass'    => 'page-about',
    'searchAction' => url('shop'),
]])

@section('content')
  <main class="page-main">
    <article class="doc-body">
      <header class="doc-head reveal">
        <p class="doc-eyebrow">About</p>
        <h1 class="doc-title">{{ $headline }}</h1>
      </header>

      @foreach ($copy as $line)
        <p class="doc-text reveal">{{ $line }}</p>
      @endforeach
    </article>
  </main>
@endsection
