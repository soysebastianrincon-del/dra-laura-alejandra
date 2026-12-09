/* Dra. Laura Alejandra Pérez — menú, entradas, cookies y Analytics (solo con consentimiento) */
(function () {
  var doc = document.documentElement;
  doc.classList.add("js");

  // cabecera con borde al hacer scroll
  var top = document.querySelector(".top");
  var onScroll = function () { top && top.classList.toggle("is-scrolled", window.scrollY > 8); };
  window.addEventListener("scroll", onScroll, { passive: true }); onScroll();

  // menú celular
  var burger = document.querySelector(".burger"), menu = document.getElementById("menu");
  if (burger && menu) burger.addEventListener("click", function () {
    var open = burger.getAttribute("aria-expanded") !== "true";
    burger.setAttribute("aria-expanded", String(open));
    burger.setAttribute("aria-label", open ? "Cerrar menú" : "Abrir menú");
    menu.classList.toggle("is-open", open);
    document.body.style.overflow = open ? "hidden" : "";
  });

  // submenús
  var toggles = document.querySelectorAll(".nav__toggle");
  function closeAll(except) {
    toggles.forEach(function (t) { if (t !== except) { t.setAttribute("aria-expanded", "false"); document.getElementById(t.getAttribute("aria-controls")).classList.remove("is-open"); } });
  }
  toggles.forEach(function (t) {
    var sub = document.getElementById(t.getAttribute("aria-controls"));
    t.addEventListener("click", function (e) {
      e.stopPropagation();
      var open = t.getAttribute("aria-expanded") !== "true";
      closeAll(t); t.setAttribute("aria-expanded", String(open)); sub.classList.toggle("is-open", open);
    });
    var group = t.parentElement;
    if (window.matchMedia("(hover: hover) and (min-width: 961px)").matches) {
      var timer;
      group.addEventListener("mouseenter", function () { clearTimeout(timer); closeAll(t); t.setAttribute("aria-expanded", "true"); sub.classList.add("is-open"); });
      group.addEventListener("mouseleave", function () { timer = setTimeout(function () { t.setAttribute("aria-expanded", "false"); sub.classList.remove("is-open"); }, 180); });
    }
  });
  document.addEventListener("click", function (e) { if (!e.target.closest(".nav__group")) closeAll(); });
  document.addEventListener("keydown", function (e) { if (e.key === "Escape") closeAll(); });

  // entradas suaves
  var items = document.querySelectorAll(".reveal");
  if ("IntersectionObserver" in window && !window.matchMedia("(prefers-reduced-motion: reduce)").matches) {
    var io = new IntersectionObserver(function (entries) {
      entries.forEach(function (en) { if (en.isIntersecting) { en.target.classList.add("is-in"); io.unobserve(en.target); } });
    }, { rootMargin: "0px 0px -8% 0px" });
    var DELAYS = [0, 70, 130];
    items.forEach(function (el, i) {
      var d = DELAYS[i % 3] + "ms";
      var target = el.classList.contains("result") ? el.querySelector("img") : el;
      if (target) target.style.transitionDelay = d;
      io.observe(el);
    });
  } else {
    items.forEach(function (el) { el.classList.add("is-in"); });
  }

  // cookies + Google Analytics (no se carga nada hasta que la persona acepta)
  var KEY = "cookies-dra-laura";
  var GA = doc.getAttribute("data-ga") || "";
  var gaReady = /^G-[A-Z0-9]+$/.test(GA) && GA.indexOf("XXXX") === -1;
  var banner = document.querySelector(".cookies");
  var loaded = false;
  function store(v) { try { localStorage.setItem(KEY, v); } catch (e) {} }
  function read() { try { return localStorage.getItem(KEY); } catch (e) { return null; } }
  function loadGA() {
    if (loaded || !gaReady) return; loaded = true;
    var s = document.createElement("script"); s.async = true; s.src = "https://www.googletagmanager.com/gtag/js?id=" + GA;
    document.head.appendChild(s);
    window.dataLayer = window.dataLayer || [];
    window.gtag = function () { window.dataLayer.push(arguments); };
    window.gtag("js", new Date()); window.gtag("config", GA, { anonymize_ip: true });
  }
  function track(name, params) { if (loaded && window.gtag) window.gtag("event", name, params || {}); }
  function show() { if (banner) banner.hidden = false; }
  function hide() { if (banner) banner.hidden = true; }

  var choice = read();
  if (choice === "accept") loadGA(); else if (choice !== "reject") show();

  document.addEventListener("click", function (e) {
    var b = e.target.closest("[data-cookies]");
    if (b) {
      var v = b.getAttribute("data-cookies"); store(v); hide();
      if (v === "accept") loadGA();
      else if (loaded) { window.location.reload(); } // si ya estaba cargado y ahora rechaza, se recarga sin Analytics
      return;
    }
    if (e.target.closest("[data-cookies-open]")) { show(); var first = banner && banner.querySelector("button"); first && first.focus(); return; }
    var wa = e.target.closest("[data-wa]");
    if (wa) track("click_whatsapp", { link_text: (wa.textContent || "").trim().slice(0, 60), page_path: location.pathname });
  });
})();
