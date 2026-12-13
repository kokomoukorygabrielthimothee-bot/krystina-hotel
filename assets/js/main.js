/* Krystina Hôtel — interactions */
(function () {
  'use strict';

  // En-tête : ombre au défilement
  var header = document.querySelector('.header');
  function onScroll() {
    if (header) header.classList.toggle('is-scrolled', window.scrollY > 30);
  }
  window.addEventListener('scroll', onScroll, { passive: true });
  onScroll();

  // Menu mobile
  var burger = document.querySelector('.burger');
  if (burger) {
    burger.addEventListener('click', function () {
      var open = document.body.classList.toggle('menu-open');
      burger.setAttribute('aria-expanded', open ? 'true' : 'false');
    });
    document.querySelectorAll('.mobile-menu a').forEach(function (a) {
      a.addEventListener('click', function () { document.body.classList.remove('menu-open'); });
    });
  }

  // Diaporama du hero
  var slides = document.querySelectorAll('.hero__slides img');
  if (slides.length > 1) {
    var i = 0;
    setInterval(function () {
      slides[i].classList.remove('is-active');
      i = (i + 1) % slides.length;
      slides[i].classList.add('is-active');
    }, 6000);
  }

  // Apparition au défilement
  var reveals = document.querySelectorAll('.reveal');
  if ('IntersectionObserver' in window) {
    var io = new IntersectionObserver(function (entries) {
      entries.forEach(function (e) {
        if (e.isIntersecting) { e.target.classList.add('is-visible'); io.unobserve(e.target); }
      });
    }, { threshold: 0.12, rootMargin: '0px 0px -40px 0px' });
    reveals.forEach(function (el) { io.observe(el); });
  } else {
    reveals.forEach(function (el) { el.classList.add('is-visible'); });
  }

  // Filtres des activités
  var filterBtns = document.querySelectorAll('.filters button');
  filterBtns.forEach(function (btn) {
    btn.addEventListener('click', function () {
      var f = btn.getAttribute('data-filter');
      filterBtns.forEach(function (b) { b.classList.toggle('is-active', b === btn); });
      document.querySelectorAll('.activity').forEach(function (card) {
        var show = f === 'all' || (card.getAttribute('data-cat') || '').split(' ').indexOf(f) !== -1;
        card.classList.toggle('is-hidden', !show);
      });
    });
  });

  // Visionneuse (lightbox)
  var links = Array.prototype.slice.call(document.querySelectorAll('[data-lightbox]'));
  if (links.length) {
    var lb = document.createElement('div');
    lb.className = 'lightbox';
    lb.setAttribute('role', 'dialog');
    lb.setAttribute('aria-modal', 'true');
    lb.innerHTML = '<button class="lb-close" aria-label="Fermer">×</button>' +
      '<button class="lb-prev" aria-label="Précédente">‹</button>' +
      '<img alt="">' +
      '<button class="lb-next" aria-label="Suivante">›</button>';
    document.body.appendChild(lb);
    var img = lb.querySelector('img');
    var current = 0;
    var show = function (n) {
      current = (n + links.length) % links.length;
      img.src = links[current].getAttribute('href');
      var inner = links[current].querySelector('img');
      img.alt = inner ? inner.alt : '';
    };
    var close = function () { lb.classList.remove('is-open'); };
    links.forEach(function (a, n) {
      a.addEventListener('click', function (e) { e.preventDefault(); show(n); lb.classList.add('is-open'); });
    });
    lb.querySelector('.lb-close').addEventListener('click', close);
    lb.querySelector('.lb-prev').addEventListener('click', function () { show(current - 1); });
    lb.querySelector('.lb-next').addEventListener('click', function () { show(current + 1); });
    lb.addEventListener('click', function (e) { if (e.target === lb) close(); });
    document.addEventListener('keydown', function (e) {
      if (!lb.classList.contains('is-open')) return;
      if (e.key === 'Escape') close();
      if (e.key === 'ArrowLeft') show(current - 1);
      if (e.key === 'ArrowRight') show(current + 1);
    });
  }

  // Dates par défaut (aujourd'hui / demain)
  function iso(d) { return d.toISOString().slice(0, 10); }
  var today = new Date();
  var tomorrow = new Date(Date.now() + 86400000);
  document.querySelectorAll('input[name="arrivee"]').forEach(function (el) {
    el.min = iso(today);
    if (!el.value) el.value = iso(today);
  });
  document.querySelectorAll('input[name="depart"]').forEach(function (el) {
    el.min = iso(tomorrow);
    if (!el.value) el.value = iso(tomorrow);
  });

  // Formulaires -> e-mail pré-rempli (site statique, sans serveur)
  document.querySelectorAll('form[data-mailto]').forEach(function (form) {
    form.addEventListener('submit', function (e) {
      e.preventDefault();
      var to = form.getAttribute('data-mailto');
      var subject = form.getAttribute('data-subject') || 'Demande depuis le site';
      var lines = [];
      Array.prototype.forEach.call(form.elements, function (el) {
        if (!el.name || el.type === 'submit') return;
        var label = el.getAttribute('data-label') || el.name;
        if (el.value) lines.push(label + ' : ' + el.value);
      });
      var room = form.querySelector('[name="chambre"]');
      if (room && room.value) subject += ' — ' + room.value;
      window.location.href = 'mailto:' + to +
        '?subject=' + encodeURIComponent(subject) +
        '&body=' + encodeURIComponent(lines.join('\n') + '\n\n— Envoyé depuis krystina-hotel.com');
    });
  });
})();
