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

  // resultados: filtro por zona (sin JS se ven todos)
  var filters = document.querySelector(".filters");
  if (filters) {
    var figs = document.querySelectorAll(".results--all .result");
    var apply = function (cat) {
      filters.querySelectorAll(".filter").forEach(function (b) { b.setAttribute("aria-pressed", String(b.getAttribute("data-filter") === cat)); });
      figs.forEach(function (f) {
        var ok = !cat || (" " + f.getAttribute("data-cat") + " ").indexOf(" " + cat + " ") > -1;
        f.hidden = !ok; if (ok) f.classList.add("is-in");
      });
    };
    filters.hidden = false;
    filters.addEventListener("click", function (e) {
      var b = e.target.closest(".filter"); if (!b) return;
      var cat = b.getAttribute("data-filter"); apply(cat);
      try { history.replaceState(null, "", cat ? "?ver=" + cat : location.pathname); } catch (err) {}
    });
    var ver = new URLSearchParams(location.search).get("ver");
    if (ver && filters.querySelector('[data-filter="' + ver + '"]')) apply(ver);
  }

  // agenda: arma el mensaje y abre WhatsApp (no se guarda nada en la web)
  var form = document.querySelector("[data-agenda]");
  if (form) {
    var sel = form.querySelector("select");
    var t = new URLSearchParams(location.search).get("t");
    if (t && sel.querySelector('option[value="' + t + '"]')) sel.value = t;
    var err = form.querySelector(".agenda__err"), done = form.querySelector(".agenda__done"), box = form.querySelector('[name="autorizo"]');
    box.addEventListener("change", function () { if (box.checked) err.hidden = true; });
    form.addEventListener("submit", function (e) {
      e.preventDefault();
      if (!box.checked) { err.hidden = false; box.focus(); return; }
      var trat = sel.options[sel.selectedIndex].text;
      var m = form.querySelector('[name="momento"]:checked');
      var nombre = (form.querySelector('[name="nombre"]').value || "").trim();
      var txt = "Hola, Dra. Laura" + (nombre ? ", soy " + nombre : "") + ". Quiero agendar una valoración.\n" +
        "Tratamiento: " + trat + "\n" + "Me queda mejor: " + (m ? m.value : "Me da igual");
      var phone = form.getAttribute("data-phone");
      track("generate_lead", { method: "whatsapp", treatment: sel.value });
      if (phone) { window.open("https://wa.me/" + phone + "?text=" + encodeURIComponent(txt), "_blank", "noopener"); return; }
      // sin número: se copia el mensaje y se abre el chat de WhatsApp Business
      var win = window.open(form.getAttribute("data-wa-url"), "_blank"); if (win) { try { win.opener = null; } catch (e3) {} }
      var copied = false;
      try { if (navigator.clipboard) { navigator.clipboard.writeText(txt); copied = true; } } catch (err2) {}
      done.innerHTML = "";
      var p = document.createElement("p"); p.style.margin = "0"; p.style.fontWeight = "600";
      p.textContent = copied ? "Copiamos tu mensaje. En WhatsApp, pégalo en el chat y envíalo:" : "Copia este mensaje y envíalo en el chat de WhatsApp:";
      var pre = document.createElement("pre"); pre.textContent = txt;
      done.appendChild(p); done.appendChild(pre);
      if (!win) { var a = document.createElement("a"); a.href = form.getAttribute("data-wa-url"); a.target = "_blank"; a.rel = "noopener"; a.textContent = "Abrir WhatsApp"; a.className = "link"; done.appendChild(a); }
      done.hidden = false;
    });
  }
})();
