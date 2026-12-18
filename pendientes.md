# Pendientes — Dra. Laura Alejandra Pérez

Nada de esto se inventó: todo lo marcado como PENDIENTE o PROVISIONAL en la web sale de esta lista. **La web no se publica en el dominio definitivo sin los puntos marcados con 🔒.**

## Preguntarle a la Dra.
- 🔒 **Profesión y registro**: ¿es médica u odontóloga? Universidad, año y número de ReTHUS. Su máster es en armonización *orofacial* y se formó en FACOP (Brasil), algo típico de odontología. Hasta confirmarlo, la web dice "Dra." y nunca "médica".
- **Apellido**: el logo dice "Laura Alejandra Pérez" pero el usuario de Instagram termina en "mr". Confirmar nombre completo como quiere que aparezca.
- 🔒 **Datos legales**: nombre legal o razón social, NIT o cédula, dirección, teléfono y correo para temas de datos personales (pie legal y política de datos).
- **Dirección del consultorio** y horario de atención (y si hay parqueadero o indicaciones).
- **Número de WhatsApp** visible (el enlace wa.me/message/… funciona pero no muestra el número). Con el número, en `build.rb` → `WA_PHONE`, la agenda abre WhatsApp con el mensaje ya escrito (hoy lo copia y el paciente lo pega).
- **Validar textos de Rinomodelación y Proyección de mentón** (páginas nuevas del 2026-12-18): tiempos, duración y zonas.
- **Precios o "desde"** de cada tratamiento, si quiere publicarlos (hoy la web no muestra precios).
- Nombres exactos de sus estudios en Brasil (FACOP) y España (Universidad Europea Miguel de Cervantes · GEH), con años.
- Nombres y formación de las **esteticistas** del equipo.
- **Depilación láser**: qué zonas ofrecen, qué equipo usan y número de sesiones habitual.
- **Faciales**: si hay más aparte de limpieza y peeling (hidrafacial, dermapen, etc.).
- **Validar textos** de todos los servicios (marcados "PROVISIONAL: texto general, por validar con la Dra. Laura").
- 🔒 **Autorización de las pacientes** para mostrar sus fotos de antes y después en la web (hoy se usan las que ella misma publica en Instagram).
- 🔒 **Gmail del negocio**, dueño de Search Console y Analytics.
- **Dominio** definitivo (en `build.rb` está `dralauraalejandraperez.com` como provisional).

## Fotos
- ✅ 2026-12-18: llegaron por Drive fotos del consultorio, de la Dra. en valoración y 21 antes y después (labios, nariz y mentón). Ya están en la web.
- Confirmar con la Dra. qué se hizo en los antes y después de perfil que no traen rótulo (`perfil-nariz-1` a `-4`, `perfil-nariz-menton-1`, `perfil-labios-menton-1`, `menton-perfil-aplicaciones`): hoy dicen "Perfil de nariz y mentón" de forma general.
- Faltan fotos de faciales, del equipo láser y de las esteticistas (esas páginas usan fotos del consultorio).
- Todas salen de su Instagram y vienen en baja resolución (360-640 px). Pedir originales en buena calidad de: resultados, la Dra. en consulta, el consultorio (historia "ESPACIO"), el equipo láser y las esteticistas.
- Logo: ya llegó el oficial (PNG 1080 px, en `_marca/`). Si existe en vector (SVG/PDF), pedirlo para que el monograma de la cabecera se vea más nítido.
- Imagen para compartir (Open Graph) 1200×630: hoy usa una foto cuadrada de resultados.

## Técnico (al publicar)
- `GA_ID` en `build.rb` con el ID real de Google Analytics.
- `INDEXAR = true` y `SITE` con el dominio definitivo al conectar el dominio. Si se publica en GitHub Pages, `BASE = "/nombre-del-repo/"`.
- Mapa del consultorio en Contacto cuando haya dirección.
- Fecha de vigencia en la política de datos = fecha de publicación.

## Contenido ampliado (2026-12-08) — validar con la Dra. Laura
- Archivo `contenido-extra.rb`: datos de la cita, zonas, cuándo no se recomienda, efectos posibles y preguntas extra de cada tratamiento. Son datos generales y orientativos: revisar tiempos, duraciones y zonas según los productos y técnicas que ella usa, y quitar lo que no ofrezca (por ejemplo masetero/bruxismo, sonrisa gingival, cuello y escote, espalda en limpieza).
- Tablas comparativas en Armonización facial y Faciales: duraciones aproximadas por validar.
- Guías nuevas en `/guias/`: bótox o ácido hialurónico, cuánto dura el ácido hialurónico, cuidados después del relleno de labios. Que la Dra. las lea y apruebe; si quiere, se firman con su nombre.
- Depilación láser: confirmar número habitual de sesiones y frecuencia con el equipo que usan.
