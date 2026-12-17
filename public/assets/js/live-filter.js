/* Beranda: ganti kategori & search tanpa reload halaman.
   Mengambil halaman hasil lewat fetch, lalu menukar <main> saja (navbar, logo 3D, keranjang tetap hidup).
   Gagal / tidak didukung → jatuh ke navigasi biasa. Butuh home.js (window.HomeRows). */
(function () {
  'use strict';
  var main = document.querySelector('main.home-main');
  if (!main || !window.fetch || !window.DOMParser) return;

  var homePath = location.pathname.replace(/\/+$/, '');
  var ctrl = null, typing = 0;

  function sameHome(url) {
    return url.origin === location.origin && url.pathname.replace(/\/+$/, '') === homePath;
  }

  function syncForms(url) {
    var search = url.searchParams.get('search') || '', cat = url.searchParams.get('category') || '';
    document.querySelectorAll('.search-form, .mobile-search').forEach(function (f) {
      var input = f.querySelector('input[name=search]');
      if (input && document.activeElement !== input) input.value = search;
      var hidden = f.querySelector('input[name=category]');
      if (cat && !hidden) {
        hidden = document.createElement('input'); hidden.type = 'hidden'; hidden.name = 'category';
        f.insertBefore(hidden, f.firstChild);
      }
      if (hidden) { if (cat) hidden.value = cat; else hidden.remove(); }
    });
  }

  function load(href, push, scroll) {
    var url = new URL(href, location.href);
    if (ctrl) ctrl.abort();
    ctrl = new AbortController();
    var current = document.querySelector('main.home-main');
    current.classList.add('is-loading');
    fetch(url.href, { signal: ctrl.signal, credentials: 'same-origin', headers: { 'X-Requested-With': 'fetch' } })
      .then(function (r) { if (!r.ok) throw new Error(r.status); return r.text(); })
      .then(function (html) {
        var doc = new DOMParser().parseFromString(html, 'text/html');
        var next = doc.querySelector('main.home-main');
        if (!next) throw new Error('no main');
        current.innerHTML = next.innerHTML;
        current.classList.remove('is-loading');
        document.title = doc.title;
        if (push) history.pushState({ live: 1 }, '', url.href);
        syncForms(url);
        // kartu produk memakai .reveal (awalnya transparan, dibuka Motion saat load): tampilkan langsung
        current.querySelectorAll('.reveal').forEach(function (el) { el.dataset.revealed = '1'; el.style.opacity = '1'; el.style.transform = 'none'; });
        if (window.HomeRows) window.HomeRows();
        if (window.Site && Site.close) { ['menuPanel'].forEach(function (id) { try { Site.close(id); } catch (e) {} }); }
        var panel = document.querySelector('.panel.active, #menuPanel.active');
        if (panel && window.Site && Site.closeAll) Site.closeAll();
        if (scroll) {
          var target = document.getElementById('products');
          if (target) window.scrollTo({ top: target.getBoundingClientRect().top + scrollY - 70, behavior: 'smooth' });
        }
      })
      .catch(function (err) {
        if (err && err.name === 'AbortError') return;
        location.href = url.href;
      });
  }

  /* klik link kategori / clear / shop all yang menuju beranda */
  document.addEventListener('click', function (e) {
    if (e.defaultPrevented || e.button !== 0 || e.metaKey || e.ctrlKey || e.shiftKey || e.altKey) return;
    var a = e.target.closest && e.target.closest('a[href]');
    if (!a || a.target === '_blank' || a.hasAttribute('download')) return;
    var url = new URL(a.href, location.href);
    if (!sameHome(url)) return;
    if (!url.search && !url.hash) return;             // logo / "Home" biasa: reload penuh
    if (url.search && !/(^|[?&])(category|search)=/.test(url.search) && url.search !== '') return;
    e.preventDefault();
    load(url.href, true, true);
  });

  /* submit search (desktop & mobile) */
  document.addEventListener('submit', function (e) {
    var f = e.target;
    if (!f.matches || !f.matches('.search-form, .mobile-search')) return;
    var url = new URL(f.action, location.href);
    if (!sameHome(url)) return;
    e.preventDefault();
    clearTimeout(typing);
    new FormData(f).forEach(function (v, k) { if (String(v).trim() !== '') url.searchParams.set(k, String(v).trim()); });
    load(url.href, true, true);
  });

  /* cari langsung saat mengetik (jeda 350 ms) */
  document.addEventListener('input', function (e) {
    var input = e.target;
    if (!input.matches || !input.matches('.search-form input[name=search], .mobile-search input[name=search]')) return;
    var f = input.form, url = new URL(f.action, location.href);
    if (!sameHome(url)) return;
    clearTimeout(typing);
    typing = setTimeout(function () {
      var q = input.value.trim(), cat = f.querySelector('input[name=category]');
      if (q) url.searchParams.set('search', q);
      if (cat && cat.value) url.searchParams.set('category', cat.value);
      load(url.href, false, false);
      history.replaceState({ live: 1 }, '', url.search ? url.href : url.pathname);
    }, 350);
  });

  window.addEventListener('popstate', function () { load(location.href, false, false); });
})();
