# encoding: utf-8
#
# Generador del sitio de la Dra. Laura Alejandra Pérez.
# Uso:  ruby build.rb   → escribe todas las páginas en ./sitio (la carpeta que se publica)
# Los enlaces internos son relativos: funciona igual en un dominio temporal,
# en GitHub Pages (usuario.github.io/repo/) y en el dominio definitivo.
# Compatible con el Ruby 2.6 que trae el Mac (nada de sintaxis de Ruby 3).

require "json"
require "fileutils"
require_relative "contenido"
require_relative "contenido-extra"
require_relative "imagenes"
require "erb"

# Suma las preguntas extra de contenido-extra.rb a cada servicio y al inicio
(SERVICES.values.flatten + [LASER]).each { |s| x = EXTRA[s[:slug]]; s[:faq] = s[:faq] + x[:faq2] if x && x[:faq2] }
FAQ_HOME.concat(FAQ_HOME_EXTRA)

# ---------------------------------------------------------------- ajustes
SITE = "https://soysebastianrincon-del.github.io/dra-laura-alejandra" # provisional (GitHub Pages). PENDIENTE: dominio definitivo (ver pendientes.md)
INDEXAR = false   # false mientras esté en dominio temporal (noindex). Cambiar a true al conectar el dominio definitivo.
GA_ID = "G-XXXXXXXXXX" # PENDIENTE: ID de medición de Google Analytics del Gmail de la Dra. Solo se carga si aceptan cookies.
BASE = "/dra-laura-alejandra/" # dónde vive el sitio en el servidor (en GitHub Pages: "/nombre-del-repo/"); lo usa la 404
OUT = File.join(__dir__, "sitio")
VERSION = Time.now.strftime("%Y%m%d%H%M")
HOY = Time.now.strftime("%Y-%m-%d")

NAME = "Dra. Laura Alejandra Pérez"
SHORT = "Dra. Laura"
WA_URL = "https://wa.me/message/P34D3NBKRQO6B1" # enlace de WhatsApp Business de su Instagram
WA_PHONE = nil # PENDIENTE: número de WhatsApp con indicativo, sin + ni espacios (ej. "573001234567"). Con él, la agenda abre WhatsApp con el mensaje ya escrito.
IG = "https://www.instagram.com/dra.lauralejandramr/"
IG_TXT = "@dra.lauralejandramr"
CITY = "Bogotá"

# Datos legales y de contacto: nil = PENDIENTE (se muestra marcado y bloquea la publicación)
LEGAL = {
  razon: nil,      # nombre legal o razón social del responsable
  nit: nil,        # NIT o cédula
  direccion: nil,  # dirección del consultorio
  telefono: nil,   # teléfono visible (el WhatsApp corto no muestra el número)
  correo: nil,     # correo para temas de datos personales
  horario: nil,
}

def dato(k, etiqueta)
  v = LEGAL[k]
  v ? h(v) : %(<span class="pend">PENDIENTE: #{etiqueta}</span>)
end

# ---------------------------------------------------------------- íconos
ARROW = '<svg class="ic" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.5" aria-hidden="true"><path d="M4 12h16M14 6l6 6-6 6"/></svg>'
WA_ICON = '<svg class="ic" viewBox="0 0 24 24" fill="currentColor" aria-hidden="true"><path d="M12 2a10 10 0 0 0-8.6 15.1L2 22l5-1.3A10 10 0 1 0 12 2Zm0 18.2a8.2 8.2 0 0 1-4.2-1.2l-.3-.2-3 .8.8-2.9-.2-.3A8.2 8.2 0 1 1 12 20.2Zm4.5-6.1c-.2-.1-1.5-.7-1.7-.8-.2-.1-.4-.1-.6.1l-.8 1c-.1.2-.3.2-.5.1a6.7 6.7 0 0 1-3.3-2.9c-.3-.4.3-.4.7-1.3.1-.2 0-.3 0-.4l-.8-1.8c-.2-.5-.4-.4-.6-.4h-.5a1 1 0 0 0-.7.3 3 3 0 0 0-.9 2.2 5.2 5.2 0 0 0 1.1 2.7 11.8 11.8 0 0 0 4.5 4c1.7.7 2.3.8 3.2.6.5-.1 1.5-.6 1.7-1.2.2-.6.2-1.1.2-1.2-.1-.1-.3-.2-.5-.3Z"/></svg>'
CHEV = '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.6" aria-hidden="true"><path d="M6 9l6 6 6-6"/></svg>'
IG_ICON = '<svg class="ic" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.5" aria-hidden="true"><rect x="3" y="3" width="18" height="18" rx="5"/><circle cx="12" cy="12" r="4"/><circle cx="17.5" cy="6.5" r=".8" fill="currentColor"/></svg>'

# ---------------------------------------------------------------- helpers
def h(s)
  s.to_s.gsub("&", "&amp;").gsub("<", "&lt;").gsub(">", "&gt;").gsub('"', "&quot;")
end

def wa_href(text = nil)
  return WA_URL unless WA_PHONE
  text ? "https://wa.me/#{WA_PHONE}?text=#{ERB::Util.url_encode(text)}" : "https://wa.me/#{WA_PHONE}"
end

def wa_btn(label = "Agendar por WhatsApp", cls = "btn btn--primary", text = nil)
  %(<a class="#{cls}" href="#{wa_href(text)}" target="_blank" rel="noopener" data-wa>#{WA_ICON}<span>#{label}</span></a>)
end

# botón que lleva a la agenda de la página de contacto (con el tratamiento ya elegido)
def agenda_btn(rel, label = "Agendar valoración", cls = "btn btn--primary", slug = nil)
  q = slug ? "?t=#{slug}" : ""
  %(<a class="#{cls}" href="#{rel}contacto/#{q}#agenda">#{label}</a>)
end

def provisional(txt = "PROVISIONAL: texto general, por validar con la Dra. Laura")
  %(<p class="prov" role="note">#{txt}</p>)
end

def img(rel, file, alt, w, hgt, extra = "")
  lazy = extra.include?("fetchpriority") ? "" : ' loading="lazy" decoding="async"'
  %(<img src="#{rel}assets/img/#{file}" alt="#{h(alt)}" width="#{w}" height="#{hgt}"#{lazy} #{extra}>)
end

IMG_SIZE = Hash.new([640, 640]).merge(
  "dra-laura-graduacion-facop.jpg" => [480, 640], "dra-laura-consultorio.jpg" => [360, 640],
  "resultado-armonizacion-natural.jpg" => [480, 640], "resultado-labios-acido-hialuronico.jpg" => [640, 640],
  "perfil-armonizacion-facial.jpg" => [640, 640], "antes-despues-labios-1.jpg" => [640, 640],
  "antes-despues-labios-2.jpg" => [480, 640], "antes-despues-labios-3.jpg" => [480, 640],
  "antes-despues-labios-4.jpg" => [360, 640], "antes-despues-labios-5.jpg" => [360, 640],
  "relleno-labios-volumen.jpg" => [360, 640]
)

def photo(rel, file, alt, extra = "")
  w, hh = IMG_REAL[file] || IMG_SIZE[file]
  img(rel, file, alt, w, hh, extra)
end

# Antes y después que envió la Dra. (carpetas de Drive "Labios" y "Mentón, Rino", 2026-12-09).
# Categorías para los filtros: labios, nariz, menton.
RESULTS = [
  ["rino-labios-menton-1.jpg", "Rinomodelación, labios y mentón: antes (izquierda) y después (derecha)", %w[nariz labios menton]],
  ["labios-efecto-natural.jpg", "Labios con efecto natural: antes (arriba) y después (abajo)", %w[labios]],
  ["proyeccion-menton-1.jpg", "Proyección de mentón para perfilar el rostro: antes (arriba) y después (abajo)", %w[menton]],
  ["rinomodelacion-menton.jpg", "Rinomodelación y proyección de mentón con 1 ml: antes (arriba) y después (abajo)", %w[nariz menton]],
  ["labios-protagonistas.jpg", "Labios con más protagonismo sin perder naturalidad: antes (arriba) y después (abajo)", %w[labios]],
  ["rino-labios-1.jpg", "Rinomodelación y labios para un perfil más definido: antes (arriba) y después (abajo)", %w[nariz labios]],
  ["rinomodelacion-1.jpg", "Rinomodelación: perfil de la nariz antes (izquierda) y después (derecha)", %w[nariz]],
  ["labios-volumen-1.jpg", "Relleno de labios: antes (arriba) y recién aplicado (abajo)", %w[labios]],
  ["rino-labios-2.jpg", "Labios y rinomodelación: antes (arriba) y después (abajo)", %w[nariz labios]],
  ["labios-forma-natural.jpg", "Relleno que conserva la forma natural del labio: antes (arriba) y recién aplicado (abajo)", %w[labios]],
  ["perfil-nariz-1.jpg", "Perfil de nariz y mentón: antes (izquierda) y después (derecha)", %w[nariz menton]],
  ["labios-volumen-2.jpg", "Relleno de labios: antes (arriba) y recién aplicado (abajo)", %w[labios]],
  ["menton-perfil-aplicaciones.jpg", "Perfil antes, después de la primera aplicación y después de la segunda", %w[menton]],
  ["perfil-nariz-menton-1.jpg", "Perfil de nariz y mentón: antes (izquierda) y después (derecha)", %w[nariz menton]],
  ["labios-antes-despues-2.jpg", "Relleno de labios: después y, en el círculo, antes", %w[labios]],
  ["perfil-nariz-2.jpg", "Perfil de nariz y mentón: antes (izquierda) y después (derecha)", %w[nariz menton]],
  ["labios-antes-despues-1.jpg", "Relleno de labios: recién aplicado y, en el círculo, antes", %w[labios]],
  ["perfil-nariz-3.jpg", "Perfil de nariz y mentón: antes (izquierda) y después (derecha)", %w[nariz menton]],
  ["perfil-labios-menton-1.jpg", "Perfil antes (izquierda) y después (derecha)", %w[labios menton]],
  ["perfil-nariz-4.jpg", "Perfil de nariz y mentón: antes (izquierda) y después (derecha)", %w[nariz menton]],
  ["labios-inflamacion.jpg", "Labios recién aplicados, con la inflamación normal de los primeros días", %w[labios]],
]
RESULT_FILES = RESULTS.map(&:first)
RES_CATS = [["labios", "Labios"], ["nariz", "Nariz"], ["menton", "Mentón y perfil"]]
SERVICE_RESULT_CAT = { "relleno-de-labios" => "labios", "rinomodelacion" => "nariz", "proyeccion-de-menton" => "menton", "acido-hialuronico" => "menton", "full-face" => "nariz" }

def result_fig(rel, file, cap, cats = [])
  %(<figure class="result reveal" data-cat="#{cats.join(' ')}">#{photo(rel, file, cap)}<figcaption>#{h(cap)}</figcaption></figure>)
end

def results_grid(rel, list, cls = "")
  %(<div class="results #{cls}">#{list.map { |f, c, k| result_fig(rel, f, c, k || []) }.join}</div>)
end

RESULT_NOTE = "Pacientes de la Dra. Laura. Las fotos recién aplicadas incluyen la inflamación normal de los primeros días. Los resultados varían en cada persona."

# ---------------------------------------------------------------- consultorio
CONSULTORIO = [
  ["consultorio-recepcion.jpg", "Recepción del consultorio de la Dra. Laura Alejandra Pérez en Bogotá, con su logo"],
  ["dra-laura-valoracion-2.jpg", "La Dra. Laura conversando con una paciente durante la valoración"],
  ["consultorio-vitrinas.jpg", "Vitrinas con los productos que usa la Dra. Laura"],
  ["consultorio-ingreso.jpg", "Sala de espera del consultorio"],
]

def gallery_html(rel)
  %(<div class="gallery reveal">#{CONSULTORIO.map { |f, a| %(<figure>#{photo(rel, f, a)}</figure>) }.join}</div>)
end

# ---------------------------------------------------------------- agenda (arma el mensaje y abre WhatsApp; no guarda nada)
def agenda_options
  groups = CATEGORIES.map { |c|
    %(<optgroup label="#{h(c[:name])}">#{SERVICES[c[:slug]].map { |s| %(<option value="#{s[:slug]}">#{h(s[:name])}</option>) }.join}</optgroup>)
  }.join
  %(<option value="valoracion">Valoración general: aún no sé qué necesito</option>#{groups}<option value="depilacion-laser">Depilación láser</option>)
end

def agenda_html(rel)
  times = ["Entre semana, en la mañana", "Entre semana, en la tarde", "Sábado", "Me da igual"]
  <<~HTML
    <section class="section section--blush" id="agenda">
      <div class="wrap agenda">
        <div class="agenda__intro reveal">
          <h2>Agenda tu valoración</h2>
          <p>Elige el tratamiento y el momento que te queda mejor. Armamos el mensaje por ti y lo envías por WhatsApp; el equipo te confirma el día y la hora.</p>
          #{checks(["Toda cita empieza con una valoración con la Dra. Laura", "Te respondemos por WhatsApp en el horario de atención", "Al confirmar te enviamos la dirección del consultorio en #{CITY}"])}
        </div>
        <form class="agenda__form reveal" data-agenda data-phone="#{WA_PHONE}" data-wa-url="#{WA_URL}" novalidate>
          <div class="field">
            <label for="ag-trat">¿Qué tratamiento te interesa?</label>
            <select id="ag-trat" name="tratamiento">#{agenda_options}</select>
          </div>
          <fieldset class="field">
            <legend>¿Cuándo te queda mejor?</legend>
            <div class="chips">#{times.each_with_index.map { |t, i| %(<label class="chip"><input type="radio" name="momento" value="#{h(t)}"#{i == 3 ? ' checked' : ''}><span>#{h(t)}</span></label>) }.join}</div>
          </fieldset>
          <div class="field">
            <label for="ag-nombre">Tu nombre <span class="opt">(opcional)</span></label>
            <input id="ag-nombre" name="nombre" type="text" autocomplete="given-name" maxlength="60">
          </div>
          <label class="consent"><input type="checkbox" name="autorizo" required><span>Autorizo a la Dra. Laura Alejandra Pérez a tratar mis datos personales para gestionar mi cita, según su <a href="#{rel}politica-de-datos/">Política de tratamiento de datos</a>.</span></label>
          <p class="agenda__err" role="alert" hidden>Para enviar, acepta el tratamiento de tus datos.</p>
          <button class="btn btn--primary btn--block" type="submit">#{WA_ICON}<span>Enviar por WhatsApp</span></button>
          <div class="agenda__done" aria-live="polite" hidden></div>
          <p class="small">Esta página no guarda tus datos: el mensaje sale desde tu propio WhatsApp.</p>
        </form>
      </div>
    </section>
  HTML
end

# ---------------------------------------------------------------- qué quieres mejorar (inicio)
CONCERNS = [
  ["Labios con más volumen o mejor forma", "armonizacion-facial/relleno-de-labios/"],
  ["La curva de la nariz o la punta caída", "armonizacion-facial/rinomodelacion/"],
  ["Un mentón y un perfil más definidos", "armonizacion-facial/proyeccion-de-menton/"],
  ["Líneas de expresión en la frente y la mirada", "armonizacion-facial/toxina-botulinica/"],
  ["Ojeras, pómulos o mandíbula", "armonizacion-facial/acido-hialuronico/"],
  ["Flacidez y pérdida de firmeza", "armonizacion-facial/radiesse/"],
  ["Un cambio armónico de todo el rostro", "armonizacion-facial/full-face/"],
  ["Piel opaca, poros o manchas", "faciales/"],
  ["Vello que quieres eliminar", "depilacion-laser/"],
]

def concerns_html(rel)
  %(<ul class="concerns reveal">#{CONCERNS.map { |t, u| %(<li><a href="#{rel}#{u}"><span class="concerns__q">#{h(t)}</span><span class="concerns__a">#{h(page_name(u))}</span>#{ARROW}</a></li>) }.join}</ul>)
end

def faq_html(items)
  items.map { |q, a| %(<details class="faq__item"><summary>#{h(q)}<span class="faq__icon" aria-hidden="true"></span></summary><p>#{h(a)}</p></details>) }.join("\n")
end

def steps_html(list)
  %(<ol class="steps reveal">#{list.map { |t, d| %(<li><h3>#{h(t)}</h3><p>#{h(d)}</p></li>) }.join("\n")}</ol>)
end

def checks(list)
  %(<ul class="checks">#{list.map { |x| "<li>#{h(x)}</li>" }.join}</ul>)
end

def rows(rel, cat_slug)
  SERVICES[cat_slug].map { |s|
    %(<li><a href="#{rel}#{cat_slug}/#{s[:slug]}/"><span class="rows__name">#{h(s[:name])}</span><span class="rows__desc">#{h(s[:short])}</span>#{ARROW}</a></li>)
  }.join("\n")
end

REL_NOW = [""]
def cta_band(title = "Agenda tu valoración", text = "Elige el tratamiento y el momento que te queda mejor, o escríbenos directo por WhatsApp. Te confirmamos tu cita en Bogotá.")
  <<~HTML
    <section class="cta">
      <div class="wrap cta__inner">
        <div>
          <h2>#{title}</h2>
          <p>#{text}</p>
        </div>
        <div class="cta__side">
          <div class="cta__btns">#{agenda_btn(REL_NOW[0], "Agendar cita", "btn btn--light")}#{wa_btn("WhatsApp", "btn btn--outline-light")}</div>
          <p class="cta__meta">Consultorio en #{CITY} · #{dato(:horario, "horario")}</p>
        </div>
      </div>
    </section>
  HTML
end

def crumbs_html(rel, crumbs)
  parts = crumbs.map { |href, l| href ? %(<span aria-hidden="true">/</span><a href="#{rel}#{href}">#{h(l)}</a>) : %(<span aria-hidden="true">/</span><span aria-current="page">#{h(l)}</span>) }.join
  %(<nav class="crumbs" aria-label="Ruta"><a href="#{rel.empty? ? './' : rel}">Inicio</a>#{parts}</nav>)
end

def page_head(rel, title, lead, crumbs, media = nil, slug = nil)
  ba = media && RESULT_FILES.include?(media[0])
  media_html = media ? %(<figure class="phead__media#{ba ? ' phead__media--ba' : ''}">#{photo(rel, media[0], media[1], 'fetchpriority="high"')}#{ba ? '<figcaption>Paciente de la Dra. Laura</figcaption>' : ''}</figure>) : ""
  <<~HTML
    <section class="phead#{media ? ' phead--media' : ''}">
      <div class="wrap phead__inner">
        <div class="phead__copy">
          #{crumbs_html(rel, crumbs)}
          <h1>#{h(title)}</h1>
          <p class="lead">#{h(lead)}</p>
          <div class="phead__actions">#{agenda_btn(rel, "Agendar valoración", "btn btn--primary", slug)}#{wa_btn("WhatsApp", "btn btn--ghost")}</div>
        </div>
        #{media_html}
      </div>
    </section>
  HTML
end

# ---------------------------------------------------------------- datos estructurados
PAGE_LD = Hash.new { |hh, k| hh[k] = [] }

CRUMB_NAMES = { "armonizacion-facial" => "Armonización facial", "faciales" => "Faciales", "depilacion-laser" => "Depilación láser",
                "resultados" => "Resultados", "dra-laura" => "La Dra. Laura", "contacto" => "Contacto",
                "politica-de-datos" => "Política de tratamiento de datos", "guias" => "Guías" }
SERVICES.each_value { |list| list.each { |s| CRUMB_NAMES[s[:slug]] = s[:name] } }
GUIDES.each { |g| CRUMB_NAMES[g[:slug]] = g[:title] }

def business_ld
  ld = {
    "@context" => "https://schema.org", "@type" => ["MedicalBusiness", "HealthAndBeautyBusiness"],
    "@id" => "#{SITE}/#negocio",
    "name" => NAME, "alternateName" => "Dra. Laura · Armonización facial",
    "description" => "Armonización facial y medicina estética en Bogotá: relleno de labios, rinomodelación, proyección de mentón, toxina botulínica, ácido hialurónico, Radiesse, hilos tensores, faciales y depilación láser.",
    "url" => "#{SITE}/", "image" => ["#{SITE}/assets/img/og-dra-laura.jpg", "#{SITE}/assets/img/consultorio-recepcion.jpg"], "logo" => "#{SITE}/assets/img/logo-dra-laura.jpg",
    "areaServed" => { "@type" => "City", "name" => "Bogotá" },
    "address" => { "@type" => "PostalAddress", "addressLocality" => "Bogotá", "addressRegion" => "Bogotá D.C.", "addressCountry" => "CO" },
    "sameAs" => [IG],
    "founder" => { "@type" => "Person", "name" => NAME, "jobTitle" => "Máster en armonización orofacial" },
    "hasOfferCatalog" => { "@type" => "OfferCatalog", "name" => "Tratamientos",
      "itemListElement" => (SERVICES.values.flatten + [LASER]).map { |s| { "@type" => "Offer", "itemOffered" => { "@type" => "Service", "name" => s[:name] } } } },
  }
  ld["address"]["streetAddress"] = LEGAL[:direccion] if LEGAL[:direccion]
  ld["telephone"] = LEGAL[:telefono] if LEGAL[:telefono]
  ld
end

def faq_ld(items)
  { "@context" => "https://schema.org", "@type" => "FAQPage",
    "mainEntity" => items.map { |q, a| { "@type" => "Question", "name" => q, "acceptedAnswer" => { "@type" => "Answer", "text" => a } } } }
end

def service_ld(s, path)
  type = s[:kind] == "procedure" ? "MedicalProcedure" : "Service"
  o = { "@context" => "https://schema.org", "@type" => type, "name" => s[:name], "description" => s[:desc], "url" => "#{SITE}/#{path}",
        "provider" => { "@id" => "#{SITE}/#negocio" }, "areaServed" => { "@type" => "City", "name" => "Bogotá" } }
  o["procedureType"] = "https://schema.org/NoninvasiveProcedure" if type == "MedicalProcedure"
  x = EXTRA[s[:slug]]
  if x && type == "MedicalProcedure"
    o["bodyLocation"] = x[:body]
    o["howPerformed"] = s[:steps].map { |t, d| "#{t}: #{d}" }.join(" ")
    o["preparation"] = PREP.join(". ")
    o["followup"] = s[:after].join(". ")
  elsif x
    o["serviceType"] = s[:name]
  end
  o
end

def breadcrumb_ld(path)
  parts = path.split("/").reject(&:empty?)
  items = [{ "@type" => "ListItem", "position" => 1, "name" => "Inicio", "item" => "#{SITE}/" }]
  parts.each_with_index do |p, i|
    items << { "@type" => "ListItem", "position" => i + 2, "name" => CRUMB_NAMES[p] || p, "item" => "#{SITE}/#{parts[0..i].join('/')}/" }
  end
  { "@context" => "https://schema.org", "@type" => "BreadcrumbList", "itemListElement" => items }
end

def jsonld(path)
  out = [business_ld]
  out << breadcrumb_ld(path) unless path.empty?
  out.concat(PAGE_LD[path])
  out.map { |o| %(<script type="application/ld+json">#{JSON.generate(o)}</script>) }.join("\n")
end

# ---------------------------------------------------------------- plantilla
NAV = [
  ["armonizacion-facial/", "Armonización facial", "armonizacion-facial"],
  ["faciales/", "Faciales", "faciales"],
  ["depilacion-laser/", "Depilación láser", nil],
  ["resultados/", "Resultados", nil],
  ["dra-laura/", "La Dra. Laura", nil],
  ["contacto/", "Contacto", nil],
]

def nav_html(rel, path)
  NAV.map { |href, label, cat|
    cur = path.start_with?(href) ? ' aria-current="page"' : ""
    if cat
      sub = SERVICES[cat].map { |s| u = "#{cat}/#{s[:slug]}/"; %(<a href="#{rel}#{u}"#{path == u ? ' aria-current="page"' : ""}><strong>#{h(s[:name])}</strong><span>#{h(s[:menu])}</span></a>) }.join
      id = "sub-#{cat}"
      %(<div class="nav__group"><a class="nav__top" href="#{rel}#{href}"#{cur}>#{label}</a><button class="nav__toggle" type="button" aria-expanded="false" aria-controls="#{id}" aria-label="Ver tratamientos de #{label.downcase}">#{CHEV}</button><div class="nav__sub" id="#{id}">#{sub}<a class="nav__all" href="#{rel}#{href}">Ver todo #{label.downcase}</a></div></div>)
    else
      %(<a href="#{rel}#{href}"#{cur}>#{label}</a>)
    end
  }.join
end

def wordmark(rel, home)
  %(<a class="brand" href="#{home}" aria-label="#{NAME}, inicio"><img class="brand__mono" src="#{rel}assets/img/marca-monograma.png" alt="" width="46" height="55"><span class="brand__txt"><span class="brand__name" translate="no">#{NAME}</span><span class="brand__sub">Armonización facial</span></span></a>)
end

def layout(path, title, desc, body_lambda, opts = {})
  rel = "../" * path.count("/")
  home = rel.empty? ? "./" : rel
  REL_NOW[0] = rel
  body = body_lambda.call(rel)
  robots = INDEXAR && !opts[:noindex] ? "index, follow, max-image-preview:large" : "noindex, follow"
  canonical = opts[:noindex] ? "" : %(<link rel="canonical" href="#{SITE}/#{path}">)
  og = opts[:og] || "og-dra-laura.jpg"
  legal_line = [dato(:razon, "nombre legal"), "NIT #{dato(:nit, 'NIT o cédula')}", dato(:direccion, "dirección"), CITY, dato(:telefono, "teléfono"), dato(:correo, "correo")].join(" · ")
  <<~HTML
    <!doctype html>
    <html lang="es-CO" data-ga="#{GA_ID}">
    <head>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1, viewport-fit=cover">
    <title>#{h(title)}</title>
    <meta name="description" content="#{h(desc)}">
    #{canonical}
    <meta name="robots" content="#{robots}">
    <meta name="author" content="#{NAME}">
    <meta name="geo.region" content="CO-DC">
    <meta name="geo.placename" content="Bogotá">
    <meta name="theme-color" content="#F8F7F5">
    <meta property="og:type" content="website">
    <meta property="og:locale" content="es_CO">
    <meta property="og:site_name" content="#{NAME}">
    <meta property="og:title" content="#{h(title)}">
    <meta property="og:description" content="#{h(desc)}">
    <meta property="og:url" content="#{SITE}/#{path}">
    <meta property="og:image" content="#{SITE}/assets/img/#{og}">
    <meta property="og:image:alt" content="#{NAME}, armonización facial en Bogotá">
    <meta name="twitter:card" content="summary_large_image">
    <link rel="icon" href="#{rel}assets/img/icono-48.png" type="image/png" sizes="48x48">
    <link rel="apple-touch-icon" href="#{rel}assets/img/icono-180.png">
    <link rel="preload" href="#{rel}assets/fonts/bodoni-moda-texto.woff2" as="font" type="font/woff2" crossorigin>
    <link rel="preload" href="#{rel}assets/fonts/hanken-grotesk.woff2" as="font" type="font/woff2" crossorigin>
    <link rel="stylesheet" href="#{rel}assets/css/styles.css?v=#{VERSION}">
    #{jsonld(path)}
    </head>
    <body>
    <a class="skip" href="#contenido">Saltar al contenido</a>
    <header class="top">
      <div class="wrap top__inner">
        #{wordmark(rel, home)}
        <nav class="nav" id="menu" aria-label="Principal">#{nav_html(rel, path)}</nav>
        #{agenda_btn(rel, "Agendar cita", "btn btn--primary btn--sm top__cta")}
        <button class="burger" type="button" aria-expanded="false" aria-controls="menu" aria-label="Abrir menú"><span></span><span></span></button>
      </div>
    </header>
    <main id="contenido">
    #{body}
    </main>
    <footer class="foot">
      <div class="wrap foot__grid">
        <div class="foot__brand">
          <img class="foot__logo" src="#{rel}assets/img/logo-dra-laura.jpg" alt="Logo Dra. Laura Alejandra Pérez, armonización facial" width="112" height="112" loading="lazy">
          <p class="foot__name">#{NAME}</p>
          <p>Armonización facial, medicina estética, faciales y depilación láser en #{CITY}.</p>
        </div>
        <div>
          <p class="foot__title">Armonización facial</p>
          <ul class="foot__list">
            #{SERVICES["armonizacion-facial"].map { |s| %(<li><a href="#{rel}armonizacion-facial/#{s[:slug]}/">#{h(s[:name])}</a></li>) }.join}
          </ul>
        </div>
        <div>
          <p class="foot__title">Piel y láser</p>
          <ul class="foot__list">
            #{SERVICES["faciales"].map { |s| %(<li><a href="#{rel}faciales/#{s[:slug]}/">#{h(s[:name])}</a></li>) }.join}
            <li><a href="#{rel}depilacion-laser/">Depilación láser</a></li>
            <li><a href="#{rel}resultados/">Resultados</a></li>
            <li><a href="#{rel}guias/">Guías</a></li>
            <li><a href="#{rel}dra-laura/">La Dra. Laura</a></li>
          </ul>
        </div>
        <div>
          <p class="foot__title">Contacto</p>
          <ul class="foot__list">
            <li><a href="#{WA_URL}" target="_blank" rel="noopener" data-wa>WhatsApp</a></li>
            <li><a href="#{IG}" target="_blank" rel="noopener">Instagram #{IG_TXT}</a></li>
            <li>#{CITY} · #{dato(:direccion, "dirección")}</li>
            <li>#{dato(:horario, "horario")}</li>
          </ul>
        </div>
      </div>
      <div class="wrap foot__legal">
        <p>© #{Time.now.year} #{legal_line}</p>
        <p>Diseño web: <a href="https://agenciasincemarketing.com/" target="_blank" rel="noopener" title="Since, agencia de marketing digital en Colombia">Since</a></p>
        <p><a href="#{rel}politica-de-datos/">Política de tratamiento de datos</a> · <button type="button" class="linklike" data-cookies-open>Configurar cookies</button></p>
        <p class="foot__disc">La información de este sitio es general y no reemplaza una valoración. Los resultados varían en cada persona.</p>
      </div>
    </footer>
    <a class="wa-float" href="#{WA_URL}" target="_blank" rel="noopener" data-wa aria-label="Escribir por WhatsApp">#{WA_ICON}</a>
    <div class="wa-bar">#{agenda_btn(rel, "Agendar cita", "wa-bar__main")}<a class="wa-bar__wa" href="#{WA_URL}" target="_blank" rel="noopener" data-wa aria-label="Escribir por WhatsApp">#{WA_ICON}</a></div>
    <div class="cookies" role="region" aria-label="Aviso de cookies" hidden>
      <p>Usamos cookies para que el sitio funcione y, si aceptas, para medir las visitas con Google Analytics. Más información en nuestra <a href="#{rel}politica-de-datos/">Política de tratamiento de datos</a>.</p>
      <div class="cookies__btns"><button type="button" class="btn btn--cookie" data-cookies="accept">Aceptar</button><button type="button" class="btn btn--cookie" data-cookies="reject">Rechazar</button></div>
    </div>
    <script src="#{rel}assets/js/main.js?v=#{VERSION}" defer></script>
    </body>
    </html>
  HTML
end

PAGES = {}

# ---------------------------------------------------------------- inicio
PAGE_LD[""] << { "@context" => "https://schema.org", "@type" => "WebSite", "name" => NAME, "url" => "#{SITE}/",
                 "inLanguage" => "es-CO", "publisher" => { "@id" => "#{SITE}/#negocio" } } << faq_ld(FAQ_HOME)
PAGES[""] = {
  title: "Armonización facial en Bogotá | Dra. Laura Alejandra Pérez",
  desc: "Dra. Laura Alejandra Pérez, máster en armonización orofacial en Bogotá: relleno de labios, rinomodelación, mentón y bótox. Mira resultados y agenda.",
  body: lambda { |rel| <<~HTML },
    <section class="hero">
      <div class="wrap hero__inner">
        <div class="hero__copy">
          <h1>Armonización facial en Bogotá que resalta tu belleza natural</h1>
          <p class="hero__lead">Soy la Dra. Laura Alejandra Pérez, máster en armonización orofacial. Labios, nariz, mentón y líneas de expresión con resultados naturales, siempre después de escucharte en una valoración.</p>
          <div class="hero__actions">
            #{agenda_btn(rel, "Agendar valoración")}
            <a class="btn btn--ghost" href="#{rel}resultados/">Ver resultados #{ARROW}</a>
          </div>
          <p class="hero__facts">Formación en Colombia, Brasil y España · Consultorio propio en #{CITY} · Faciales y depilación láser</p>
        </div>
        <figure class="hero__media">
          #{photo(rel, "dra-laura-valoracion-2.jpg", "La Dra. Laura Alejandra Pérez en una valoración con una paciente en su consultorio de Bogotá", 'fetchpriority="high"')}
          <figcaption>Valoración en el consultorio</figcaption>
        </figure>
      </div>
    </section>

    <section class="section section--tight">
      <div class="wrap">
        <div class="sechead reveal">
          <h2>¿Qué te gustaría mejorar?</h2>
          <p>Empieza por lo que te preocupa y te mostramos el tratamiento que suele ayudar. El plan final se define en la valoración.</p>
        </div>
        #{concerns_html(rel)}
      </div>
    </section>

    <section class="section section--blush">
      <div class="wrap">
        <div class="sechead sechead--row reveal">
          <div>
            <h2>Resultados de pacientes</h2>
            <p>Labios, nariz y mentón con ácido hialurónico: cambios que se notan sin dejar de verte tú.</p>
          </div>
          <a class="link" href="#{rel}resultados/">Ver los #{RESULTS.size} resultados #{ARROW}</a>
        </div>
        #{results_grid(rel, RESULTS.first(6), "results--home")}
        <p class="note">#{RESULT_NOTE}</p>
      </div>
    </section>

    <section class="section">
      <div class="wrap split">
        <figure class="split__media reveal">
          #{photo(rel, "dra-laura-valoracion.jpg", "La Dra. Laura Alejandra Pérez tomando notas durante la valoración de una paciente")}
          <figcaption>Cada plan empieza escuchándote</figcaption>
        </figure>
        <div class="split__text reveal">
          <h2>Conoce a la Dra. Laura</h2>
          <p>La Dra. Laura Alejandra Pérez es máster en armonización orofacial de la Universidad Europea Miguel de Cervantes (GEH) y se ha formado en Colombia, Brasil y España.</p>
          <p>Su forma de trabajar parte de una idea simple: resaltar lo que ya es bonito en tu rostro. Por eso escucha lo que buscas, te explica qué se puede lograr y qué no, y diseña contigo un plan a tu medida.</p>
          <a class="link" href="#{rel}dra-laura/">Su formación y su consultorio #{ARROW}</a>
        </div>
      </div>
    </section>

    <section class="section section--tight">
      <div class="wrap">
        <div class="sechead sechead--row reveal">
          <div>
            <h2>Tu consultorio en Bogotá</h2>
            <p>Un espacio tranquilo y cuidado, donde te atienden con calma desde que llegas.</p>
          </div>
          <a class="link" href="#{rel}contacto/">Cómo llegar y agendar #{ARROW}</a>
        </div>
        #{gallery_html(rel)}
      </div>
    </section>

    <section class="section">
      <div class="wrap">
        <div class="sechead reveal"><h2>Cómo es tu primera cita</h2></div>
        #{steps_html([["Agenda", "Elige el tratamiento y el momento que te sirve, y envíanos el mensaje por WhatsApp."], ["Valoración", "La Dra. analiza tu rostro, escucha lo que buscas y resuelve tus dudas."], ["Tu plan", "Te propone qué hacer, con qué producto y en qué orden, con el valor claro."], ["Procedimiento y control", "Se realiza el tratamiento y se revisa el resultado en un control."]])}
      </div>
    </section>

    #{agenda_html(rel)}

    <section class="section section--tight">
      <div class="wrap duo duo--plain">
        <a class="duo__item reveal" href="#{rel}faciales/">
          <h2>Faciales</h2>
          <p>Limpieza facial profunda y peeling con las esteticistas del equipo, para una piel limpia, uniforme y luminosa.</p>
          <span class="link">Limpieza y peeling #{ARROW}</span>
        </a>
        <a class="duo__item reveal" href="#{rel}depilacion-laser/">
          <h2>Depilación láser</h2>
          <p>Reduce el vello de forma progresiva en rostro y cuerpo, con valoración previa de tu piel.</p>
          <span class="link">Zonas y sesiones #{ARROW}</span>
        </a>
      </div>
    </section>

    <section class="section section--blush">
      <div class="wrap faq">
        <div class="sechead reveal"><h2>Preguntas frecuentes</h2></div>
        <div class="faq__list reveal">#{faq_html(FAQ_HOME)}</div>
      </div>
    </section>

    <section class="section section--tight">
      <div class="wrap">
        <div class="sechead sechead--row reveal">
          <div>
            <h2>Guías para resolver tus dudas</h2>
            <p>Lo que más nos preguntan antes de un tratamiento, explicado con calma.</p>
          </div>
          <a class="link" href="#{rel}guias/">Ver todas las guías #{ARROW}</a>
        </div>
        <ul class="rows reveal">#{related_rows(rel, GUIDES.map { |g| "guias/#{g[:slug]}/" })}</ul>
      </div>
    </section>

    #{cta_band}
  HTML
}

# ---------------------------------------------------------------- categorías
CATEGORIES.each do |c|
  path = "#{c[:slug]}/"
  PAGES[path] = {
    title: c[:title], desc: c[:desc],
    body: lambda { |rel| <<~HTML },
      #{page_head(rel, c[:h1], c[:lead], [[nil, c[:name]]], [c[:photo], c[:photo_alt]], nil)}
      <section class="section">
        <div class="wrap narrow reveal">
          <p class="big">#{h(c[:intro])}</p>
          #{provisional}
        </div>
      </section>
      <section class="section section--tight">
        <div class="wrap">
          <div class="sechead reveal"><h2>Tratamientos</h2></div>
          <ul class="rows reveal">#{rows(rel, c[:slug])}</ul>
        </div>
      </section>
      #{compare_table(rel, c[:slug])}
      #{prep_section}
      #{c[:slug] == "armonizacion-facial" ? %(<section class="section section--blush"><div class="wrap"><div class="sechead sechead--row reveal"><div><h2>Resultados de pacientes</h2></div><a class="link" href="#{rel}resultados/">Ver todos #{ARROW}</a></div>#{results_grid(rel, RESULTS.first(6), "results--home")}<p class="note">#{RESULT_NOTE}</p></div></section>) : ""}
      #{cta_band}
    HTML
  }
end

# ---------------------------------------------------------------- servicios
WHAT_TITLES = {
  "full-face" => "¿Qué es el full face?", "toxina-botulinica" => "¿Qué es la toxina botulínica?",
  "relleno-de-labios" => "¿Cómo es el relleno de labios?", "acido-hialuronico" => "¿Para qué sirve el ácido hialurónico?",
  "radiesse" => "¿Qué es Radiesse?", "hilos-tensores" => "¿Qué son los hilos tensores?",
  "limpieza-facial" => "¿Qué incluye la limpieza facial?", "peeling" => "¿Qué es un peeling?",
  "depilacion-laser" => "¿Cómo funciona la depilación láser?",
}

# ---------------------------------------------------------------- bloques de contenido ampliado
# nombre y descripción corta de cualquier página interna (para enlaces relacionados)
def page_name(p)
  fixed = { "resultados/" => "Resultados de pacientes", "contacto/" => "Agenda tu cita",
            "depilacion-laser/" => "Depilación láser", "faciales/" => "Faciales: limpieza y peeling" }
  return fixed[p] if fixed[p]
  g = GUIDES.find { |x| "guias/#{x[:slug]}/" == p }
  return g[:title] if g
  s = SERVICES.values.flatten.find { |x| p.end_with?("/#{x[:slug]}/") }
  s ? s[:name] : p
end

def page_desc(p)
  fixed = { "resultados/" => "Antes y después de labios, nariz y mentón de pacientes de la Dra. Laura.", "contacto/" => "Elige el tratamiento y agenda tu valoración por WhatsApp.",
            "depilacion-laser/" => LASER[:lead], "faciales/" => "Limpieza facial profunda y peeling con las esteticistas del equipo." }
  return fixed[p] if fixed[p]
  g = GUIDES.find { |x| "guias/#{x[:slug]}/" == p }
  return g[:lead] if g
  s = SERVICES.values.flatten.find { |x| p.end_with?("/#{x[:slug]}/") }
  s ? s[:short] : ""
end

def related_rows(rel, paths)
  paths.map { |p| %(<li><a href="#{rel}#{p}"><span class="rows__name">#{h(page_name(p))}</span><span class="rows__desc">#{h(page_desc(p))}</span>#{ARROW}</a></li>) }.join("\n")
end

def facts_table(list, caption = "Datos de la cita", head = nil)
  thead = head ? %(<thead><tr><th scope="col">#{h(head[0])}</th><th scope="col">#{h(head[1])}</th></tr></thead>) : ""
  rows_html = list.map { |k, v| %(<tr><th scope="row">#{h(k)}</th><td>#{h(v)}</td></tr>) }.join
  %(<table class="facts"><caption class="sr">#{h(caption)}</caption>#{thead}<tbody>#{rows_html}</tbody></table>)
end

def compare_table(rel, cat)
  cmp = COMPARE[cat]
  head = cmp[:cols].map { |x| %(<th scope="col">#{h(x)}</th>) }.join
  body = cmp[:rows].map { |row|
    slug = row[0]
    s = SERVICES[cat].find { |x| x[:slug] == slug }
    cells = row[1..-1].each_with_index.map { |v, i| %(<td data-label="#{h(cmp[:cols][i + 1])}">#{h(v)}</td>) }.join
    %(<tr><th scope="row"><a href="#{rel}#{cat}/#{slug}/">#{h(s[:name])}</a></th>#{cells}</tr>)
  }.join
  <<~HTML
    <section class="section section--blush">
      <div class="wrap">
        <div class="sechead reveal"><h2>#{h(cmp[:title])}</h2><p>#{h(cmp[:intro])}</p></div>
        <div class="reveal"><table class="compare"><thead><tr>#{head}</tr></thead><tbody>#{body}</tbody></table></div>
        #{provisional("PROVISIONAL: tiempos orientativos, por validar con la Dra. Laura según los productos que usa")}
      </div>
    </section>
  HTML
end

def prep_section
  <<~HTML
    <section class="section">
      <div class="wrap split split--top">
        <div class="split__text reveal">
          <h2>Antes de tu valoración</h2>
          <p>Unos pocos datos ayudan a que la cita rinda y a que el plan sea seguro para ti.</p>
        </div>
        <div class="reveal">#{checks(PREP)}</div>
      </div>
    </section>
  HTML
end

def zones_section(x)
  return "" unless x && x[:zones]
  <<~HTML
    <section class="section section--tight">
      <div class="wrap">
        <div class="sechead reveal"><h2>Zonas que se pueden tratar</h2><p>Qué zonas tratar se decide en la valoración, según tu rostro.</p></div>
        <ul class="zones reveal">#{x[:zones].map { |z| "<li>#{h(z)}</li>" }.join}</ul>
      </div>
    </section>
  HTML
end

def safety_section(rel, x)
  return "" unless x
  <<~HTML
    <section class="section section--blush">
      <div class="wrap split split--top">
        <div class="split__text reveal">
          <h2>Cuándo no se recomienda</h2>
          <p>En estos casos el tratamiento se pospone o se valora con más cuidado. Cuéntalo siempre en la valoración.</p>
          #{checks(x[:notfor])}
        </div>
        <div class="split__text reveal">
          <h2>Efectos posibles</h2>
          <p>Como todo procedimiento, puede tener efectos. La mayoría son leves y pasajeros.</p>
          #{checks(x[:effects])}
        </div>
      </div>
    </section>
    <section class="section">
      <div class="wrap">
        <div class="sechead reveal"><h2>También te puede interesar</h2></div>
        <ul class="rows reveal">#{related_rows(rel, x[:related])}</ul>
      </div>
    </section>
  HTML
end

def service_results(rel, s)
  cat = SERVICE_RESULT_CAT[s[:slug]]
  return "" unless cat
  list = RESULTS.select { |r| r[2].include?(cat) && r[0] != s[:photo] }.first(3)
  return "" if list.empty?
  <<~HTML
    <section class="section section--blush">
      <div class="wrap">
        <div class="sechead sechead--row reveal"><div><h2>Resultados de pacientes</h2><p>Casos reales de la Dra. Laura.</p></div><a class="link" href="#{rel}resultados/?ver=#{cat}">Ver más #{ARROW}</a></div>
        #{results_grid(rel, list, "results--home")}
        <p class="note">#{RESULT_NOTE}</p>
      </div>
    </section>
  HTML
end

def service_body(rel, s, crumbs, extra = "")
  x = EXTRA[s[:slug]]
  facts = x ? %(<h3 class="h3-gap">La cita en resumen</h3>#{facts_table(x[:facts])}) : ""
  <<~HTML
    #{page_head(rel, s[:h1], s[:lead], crumbs, [s[:photo], s[:photo_alt]], s[:slug])}
    <section class="section">
      <div class="wrap split split--top">
        <div class="split__text reveal">
          <h2>#{WHAT_TITLES[s[:slug]]}</h2>
          #{s[:what].map { |p| "<p>#{h(p)}</p>" }.join("\n")}
          #{facts}
          #{provisional}
        </div>
        <aside class="aside reveal">
          <h3>Puede ser para ti si</h3>
          #{checks(s[:for])}
          #{agenda_btn(rel, "Agendar valoración", "btn btn--primary btn--block", s[:slug])}
          #{wa_btn("Preguntar por WhatsApp", "btn btn--ghost btn--block", "Hola, quiero información sobre #{s[:name].sub(/ \(.*\)/, '').downcase.sub('radiesse', 'Radiesse')}")}
        </aside>
      </div>
    </section>
    #{zones_section(x)}
    #{service_results(rel, s)}
    #{extra}
    <section class="section section--blush">
      <div class="wrap">
        <div class="sechead reveal"><h2>Cómo es el procedimiento</h2></div>
        #{steps_html(s[:steps])}
      </div>
    </section>
    <section class="section">
      <div class="wrap split split--top">
        <div class="split__text reveal">
          <h2>Cuidados después</h2>
          #{checks(s[:after])}
          <p class="small">Las indicaciones exactas te las da el equipo según tu caso.</p>
        </div>
        <div class="faq__list reveal">
          <h2 class="h2-sm">Preguntas frecuentes</h2>
          #{faq_html(s[:faq])}
        </div>
      </div>
    </section>
    #{safety_section(rel, x)}
    #{cta_band("Agenda tu valoración de #{s[:name].sub(/ \(.*\)/, '').downcase.sub('radiesse', 'Radiesse')}")}
  HTML
end

SERVICES.each do |cat, list|
  cname = CATEGORIES.find { |c| c[:slug] == cat }[:name]
  list.each do |s|
    path = "#{cat}/#{s[:slug]}/"
    PAGE_LD[path] << service_ld(s, path) << faq_ld(s[:faq])
    PAGES[path] = { title: s[:title], desc: s[:desc],
                    body: lambda { |rel| service_body(rel, s, [["#{cat}/", cname], [nil, s[:name]]]) } }
  end
end

PAGE_LD["depilacion-laser/"] << service_ld(LASER, "depilacion-laser/") << faq_ld(LASER[:faq])
PAGES["depilacion-laser/"] = {
  title: LASER[:title], desc: LASER[:desc],
  body: lambda { |rel|
    zones = %(<section class="section section--tight"><div class="wrap"><div class="sechead reveal"><h2>Zonas</h2><p>Las zonas y precios exactos se confirman por WhatsApp.</p></div><ul class="zones reveal">#{LASER[:zones].map { |z| "<li>#{h(z)}</li>" }.join}</ul>#{provisional("PROVISIONAL: confirmar con la Dra. qué zonas ofrecen y con qué equipo láser")}</div></section>)
    service_body(rel, LASER, [[nil, "Depilación láser"]], zones)
  },
}

# ---------------------------------------------------------------- guías
PAGES["guias/"] = {
  title: "Guías de armonización facial y cuidado de la piel",
  desc: "Guías de la Dra. Laura Alejandra Pérez en Bogotá: diferencias entre bótox y ácido hialurónico, cuánto dura cada relleno y cuidados después del tratamiento.",
  body: lambda { |rel| <<~HTML },
    #{page_head(rel, "Guías para resolver tus dudas", "Lo que más nos preguntan antes y después de un tratamiento, explicado de forma sencilla.", [[nil, "Guías"]])}
    <section class="section section--tight">
      <div class="wrap">
        <ul class="rows reveal">#{related_rows(rel, GUIDES.map { |g| "guias/#{g[:slug]}/" })}</ul>
        #{provisional("PROVISIONAL: guías con información general, por validar con la Dra. Laura")}
      </div>
    </section>
    #{cta_band}
  HTML
}

def guide_body(rel, g)
  secs = g[:sections].each_with_index.map { |(t, ps), i|
    tbl = (i == 0 && g[:table]) ? facts_table(g[:table], "Duración aproximada por zona", ["Zona", "Duración aproximada"]) : ""
    %(<h2>#{h(t)}</h2>\n#{ps.map { |p| "<p>#{h(p)}</p>" }.join("\n")}\n#{tbl})
  }.join("\n")
  <<~HTML
    #{page_head(rel, g[:title], g[:lead], [["guias/", "Guías"], [nil, g[:title]]], [g[:photo], g[:photo_alt]])}
    <section class="section section--tight">
      <div class="wrap article reveal">
        #{secs}
        <p class="byline">Información general. No reemplaza una valoración: cada rostro es distinto.</p>
        #{provisional}
      </div>
    </section>
    <section class="section section--blush">
      <div class="wrap">
        <div class="sechead reveal"><h2>Relacionado</h2></div>
        <ul class="rows reveal">#{related_rows(rel, g[:links])}</ul>
      </div>
    </section>
    #{cta_band}
  HTML
end

GUIDES.each do |g|
  path = "guias/#{g[:slug]}/"
  PAGE_LD[path] << { "@context" => "https://schema.org", "@type" => "Article", "headline" => g[:title], "description" => g[:desc],
                     "inLanguage" => "es-CO", "mainEntityOfPage" => "#{SITE}/#{path}", "image" => "#{SITE}/assets/img/#{g[:photo]}",
                     "datePublished" => HOY, "dateModified" => HOY,
                     "author" => { "@type" => "Person", "name" => NAME, "url" => "#{SITE}/dra-laura/" },
                     "publisher" => { "@id" => "#{SITE}/#negocio" } }
  PAGES[path] = { title: g[:seo_title], desc: g[:desc], body: lambda { |rel| guide_body(rel, g) } }
end

# ---------------------------------------------------------------- resultados
PAGES["resultados/"] = {
  title: "Antes y después de labios, nariz y mentón | Dra. Laura",
  desc: "Antes y después de pacientes de la Dra. Laura Alejandra Pérez en Bogotá: relleno de labios, rinomodelación y proyección de mentón con ácido hialurónico.",
  body: lambda { |rel| <<~HTML },
    #{page_head(rel, "Resultados: antes y después", "Casos reales de pacientes de la Dra. Laura en labios, nariz y mentón. Del cambio sutil a más volumen, según lo que cada paciente buscaba.", [[nil, "Resultados"]])}
    <section class="section section--tight">
      <div class="wrap">
        <div class="filters" role="group" aria-label="Filtrar resultados por zona" hidden>
          <button type="button" class="filter" aria-pressed="true" data-filter="">Todos <span>#{RESULTS.size}</span></button>
          #{RES_CATS.map { |k, l| %(<button type="button" class="filter" aria-pressed="false" data-filter="#{k}">#{l} <span>#{RESULTS.count { |r| r[2].include?(k) }}</span></button>) }.join}
        </div>
        #{results_grid(rel, RESULTS, "results--all")}
        <p class="note">#{RESULT_NOTE}</p>
        <ul class="rows rows--compact reveal">#{related_rows(rel, ["armonizacion-facial/relleno-de-labios/", "armonizacion-facial/rinomodelacion/", "armonizacion-facial/proyeccion-de-menton/"])}</ul>
      </div>
    </section>
    #{cta_band("¿Quieres un resultado así?", "Agenda tu valoración: la Dra. Laura revisa tu rostro y te dice qué se puede lograr en tu caso.")}
  HTML
}

# ---------------------------------------------------------------- la doctora
PAGES["dra-laura/"] = {
  title: "Dra. Laura Alejandra Pérez | Armonización facial en Bogotá",
  desc: "Conoce a la Dra. Laura Alejandra Pérez, máster en armonización orofacial (Universidad Europea Miguel de Cervantes), y su consultorio en Bogotá.",
  body: lambda { |rel| <<~HTML },
    #{page_head(rel, "Dra. Laura Alejandra Pérez", "Máster en armonización orofacial, con formación en Colombia, Brasil y España. Su trabajo tiene un objetivo: resaltar tu belleza natural.", [[nil, "La Dra. Laura"]], ["dra-laura-valoracion.jpg", "La Dra. Laura Alejandra Pérez durante la valoración de una paciente en su consultorio de Bogotá"])}
    <section class="section">
      <div class="wrap split split--top">
        <div class="split__text reveal">
          <h2>Formación</h2>
          <ul class="timeline">
            <li><strong>Máster en armonización orofacial</strong><span>Universidad Europea Miguel de Cervantes · GEH (España)</span></li>
            <li><strong>Formación en armonización en Brasil</strong><span>FACOP</span></li>
            <li><strong>#{%(<span class="pend">PENDIENTE: título profesional, universidad y registro (ReTHUS)</span>)}</strong><span>Colombia</span></li>
          </ul>
          #{provisional("PENDIENTE: la Dra. debe confirmar su profesión (médica u odontóloga), universidad, año y número de registro, y los nombres exactos de sus estudios en Brasil y España")}
        </div>
        <figure class="split__media reveal">
          #{photo(rel, "dra-laura-graduacion-facop.jpg", "La Dra. Laura Alejandra Pérez con su certificado en FACOP, Brasil")}
          <figcaption>Grado en FACOP, Brasil</figcaption>
        </figure>
      </div>
    </section>
    <section class="section section--blush">
      <div class="wrap split">
        <div class="split__text reveal">
          <h2>Cómo trabaja</h2>
          <p class="big">Antes de aplicar cualquier producto, la Dra. Laura escucha lo que buscas y mira tu rostro completo. Te explica qué se puede lograr, qué no conviene y cuál es el orden adecuado, para que el resultado se vea armónico y vaya contigo.</p>
          <p>En su consultorio también trabajan esteticistas que realizan faciales y depilación láser, para que puedas cuidar tu piel y tu rostro en un mismo lugar.</p>
          #{provisional("PENDIENTE: nombres y formación de las esteticistas del equipo")}
        </div>
        <figure class="split__media reveal">
          #{photo(rel, "dra-laura-valoracion-2.jpg", "La Dra. Laura escuchando a una paciente en la valoración")}
          <figcaption>La valoración: tiempo para escucharte</figcaption>
        </figure>
      </div>
    </section>
    <section class="section">
      <div class="wrap">
        <div class="sechead reveal"><h2>El consultorio</h2><p>Un espacio luminoso y tranquilo en #{CITY}, pensado para que te sientas cómoda desde que llegas.</p></div>
        #{gallery_html(rel)}
      </div>
    </section>
    #{cta_band("Agenda tu valoración con la Dra. Laura")}
  HTML
}

# ---------------------------------------------------------------- contacto
PAGES["contacto/"] = {
  title: "Agenda tu cita | Dra. Laura Alejandra Pérez, Bogotá",
  desc: "Agenda tu valoración de armonización facial, faciales o depilación láser con la Dra. Laura Alejandra Pérez en Bogotá, por WhatsApp.",
  body: lambda { |rel| <<~HTML },
    #{page_head(rel, "Agenda tu cita", "Elige el tratamiento y el momento que te queda mejor, y envíanos el mensaje por WhatsApp. Te confirmamos el día y la hora.", [[nil, "Contacto"]], ["consultorio-recepcion.jpg", "Recepción del consultorio de la Dra. Laura Alejandra Pérez en Bogotá"])}
    #{agenda_html(rel)}
    <section class="section section--tight">
      <div class="wrap contact">
        <dl class="contact__list">
          <div><dt>WhatsApp</dt><dd><a href="#{WA_URL}" target="_blank" rel="noopener" data-wa>Escribir por WhatsApp</a></dd></div>
          <div><dt>Instagram</dt><dd><a href="#{IG}" target="_blank" rel="noopener">#{IG_TXT}</a></dd></div>
          <div><dt>Consultorio</dt><dd>#{CITY} · #{dato(:direccion, "dirección")}</dd></div>
          <div><dt>Horario</dt><dd>#{dato(:horario, "horario")}</dd></div>
          <div><dt>Teléfono</dt><dd>#{dato(:telefono, "teléfono")}</dd></div>
        </dl>
        <figure class="contact__photo">
          #{photo(rel, "consultorio-ingreso.jpg", "Sala de espera del consultorio de la Dra. Laura en Bogotá")}
          <figcaption class="small">PENDIENTE: mapa del consultorio cuando se confirme la dirección.</figcaption>
        </figure>
      </div>
    </section>
  HTML
}

# ---------------------------------------------------------------- política de datos (plantilla 1)
PAGES["politica-de-datos/"] = {
  title: "Política de tratamiento de datos | Dra. Laura Pérez",
  desc: "Política de tratamiento de datos personales del sitio web de la Dra. Laura Alejandra Pérez, según la Ley 1581 de 2012.",
  body: lambda { |rel| <<~HTML },
    <section class="phead"><div class="wrap phead__inner"><div class="phead__copy">#{crumbs_html(rel, [[nil, "Política de tratamiento de datos"]])}<h1>Política de tratamiento de datos personales</h1></div></div></section>
    <section class="section section--tight">
      <div class="wrap legal">
        <h2>1. Responsable</h2>
        <p>#{dato(:razon, "nombre legal o razón social")}, identificado con NIT o C.C. #{dato(:nit, "número")}, con domicilio en #{dato(:direccion, "dirección")}, Bogotá, Colombia. Correo: #{dato(:correo, "correo")}. Teléfono: #{dato(:telefono, "teléfono")}.</p>
        <h2>2. Qué datos recogemos</h2>
        <p>Este sitio web no guarda datos en ningún servidor. La agenda de la web solo arma un mensaje con el tratamiento que te interesa, el momento que prefieres y, si quieres, tu nombre; ese mensaje lo envías tú desde tu WhatsApp. Cuando nos escribes por WhatsApp o Instagram recibimos los datos que nos compartes por ese medio (por ejemplo, tu nombre, tu número y el tratamiento que te interesa). Si aceptas las cookies de analítica, también recogemos datos de navegación anónimos o seudónimos (páginas visitadas, tipo de dispositivo, ciudad aproximada) mediante Google Analytics.</p>
        <p>Si decides contarnos algo sobre tu salud para preparar tu valoración, ese es un dato sensible. Contarlo es opcional y solo lo usamos para ese fin.</p>
        <h2>3. Para qué los usamos</h2>
        <ul>
          <li>Responder tus mensajes y solicitudes.</li>
          <li>Gestionar tus citas: confirmarlas, recordártelas o reprogramarlas.</li>
          <li>Medir cómo se usa el sitio para mejorarlo (solo si aceptas las cookies de analítica).</li>
        </ul>
        <p>No vendemos ni cedemos tus datos a terceros. Los compartimos solo con los proveedores que nos ayudan a operar el sitio (hosting y Google Analytics), y solo para esos fines.</p>
        <h2>4. Tus derechos</h2>
        <p>Como titular de los datos puedes: conocer, actualizar y corregir tus datos; pedir prueba de la autorización que nos diste; ser informado sobre el uso que les damos; revocar la autorización o pedir que borremos tus datos cuando no exista un deber legal o contractual de conservarlos; y presentar quejas ante la Superintendencia de Industria y Comercio (SIC).</p>
        <h2>5. Cómo ejercerlos</h2>
        <p>Escríbenos a #{dato(:correo, "correo")} indicando tu nombre, tu solicitud y un dato de contacto. Las consultas se responden en máximo diez (10) días hábiles y los reclamos en máximo quince (15) días hábiles, según la Ley 1581 de 2012.</p>
        <h2>6. Cookies</h2>
        <p>Usamos cookies técnicas, necesarias para que el sitio funcione, y, solo si las aceptas, cookies de analítica de Google Analytics. Puedes aceptarlas, rechazarlas o cambiar tu elección en cualquier momento desde <button type="button" class="linklike" data-cookies-open>Configurar cookies</button>, al final de cada página.</p>
        <h2>7. Cuánto tiempo los guardamos</h2>
        <p>Los datos de citas se conservan hasta 12 meses después de la última atención, salvo que la ley exija guardarlos más tiempo (por ejemplo, la historia clínica, que se rige por su propia norma). Luego se borran.</p>
        <h2>8. Vigencia</h2>
        <p>Esta política rige desde <span class="pend">PENDIENTE: fecha de publicación</span>.</p>
      </div>
    </section>
  HTML
}

# ---------------------------------------------------------------- escribir
FileUtils.rm_rf(OUT)
FileUtils.mkdir_p(OUT)
FileUtils.cp_r(File.join(__dir__, "assets"), OUT)

PAGES.each do |path, pg|
  dir = File.join(OUT, path)
  FileUtils.mkdir_p(dir)
  File.write(File.join(dir, "index.html"), layout(path, pg[:title], pg[:desc], pg[:body]))
end

# 404: se sirve en cualquier ruta, así que sus enlaces relativos se anclan con <base href=BASE>
not_found = layout("", "Página no encontrada | #{NAME}", "La página que buscas no existe.", lambda { |rel| <<~HTML }, noindex: true)
  <section class="section notfound">
    <div class="wrap narrow">
      <h1>Esta página no existe</h1>
      <p class="big">Puede que el enlace haya cambiado. Vuelve al inicio o escríbenos y te ayudamos.</p>
      <div class="hero__actions"><a class="btn btn--primary" href="./">Volver al inicio</a>#{wa_btn("Escribir por WhatsApp", "btn btn--ghost")}</div>
    </div>
  </section>
HTML
File.write(File.join(OUT, "404.html"), not_found.sub("<head>", %(<head>\n<base href="#{BASE}">)))

File.write(File.join(OUT, "robots.txt"), "User-agent: *\nAllow: /\n\nSitemap: #{SITE}/sitemap.xml\n")
urls = PAGES.keys.map { |p|
  pr = p.empty? ? "1.0" : (p.count("/") == 1 ? "0.8" : "0.7")
  pr = "0.3" if p.start_with?("politica")
  "  <url><loc>#{SITE}/#{p}</loc><lastmod>#{HOY}</lastmod><priority>#{pr}</priority></url>"
}
File.write(File.join(OUT, "sitemap.xml"), %(<?xml version="1.0" encoding="UTF-8"?>\n<urlset xmlns="http://www.sitemaps.org/schemas/sitemap/0.9">\n#{urls.join("\n")}\n</urlset>\n))

puts "Listo: #{PAGES.size} páginas + 404 en #{OUT}"
