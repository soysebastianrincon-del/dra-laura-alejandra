# Capa Google y legal — Dra. Laura Alejandra Pérez

## Legal (Ley 1581 de 2012)
- [x] Página `/politica-de-datos/` con la plantilla 1 adaptada (la web no tiene formularios; datos por WhatsApp/Instagram; nota de dato sensible de salud). Faltan los datos del responsable → `pendientes.md`.
- [x] Formularios: no hay. Si se agrega agenda o formulario, casilla de autorización sin marcar (plantilla 2) y, para motivo de consulta, plantilla 2B.
- [x] Pie legal en todas las páginas (nombre legal, NIT, dirección, teléfono, correo, política y "Configurar cookies"). Con PENDIENTE visibles hasta tener los datos.
- [x] Aviso de cookies: "Aceptar" y "Rechazar" del mismo tamaño; la elección se guarda; se reabre desde el pie. Probado: con "Rechazar" no se carga ningún recurso externo; con "Aceptar" se guarda la elección sin errores.
- [x] Contenido honesto: sin reseñas, cifras ni precios inventados; fotos con nota de que los resultados varían.
- [ ] Autorización de las pacientes para sus fotos (pendiente).

## Google (técnico)
- [x] `robots.txt` permite todo y apunta al sitemap.
- [x] `sitemap.xml` con las 16 páginas públicas.
- [x] Favicon (SVG + PNG 180) e imagen Open Graph en todas las páginas.
- [x] Página 404 propia.
- [x] Enlaces internos revisados: 0 rotos. Un solo H1 por página; todas las imágenes con alt.
- [x] Datos estructurados: MedicalBusiness/HealthAndBeautyBusiness en todas, BreadcrumbList, MedicalProcedure/Service por tratamiento y FAQPage.
- [x] Google Analytics preparado: `GA_ID` en un solo lugar (`build.rb`), se carga solo tras aceptar cookies; evento `click_whatsapp` en cada botón de WhatsApp.
- [x] `noindex` mientras `INDEXAR = false` (dominio temporal).
- [ ] Search Console y Analytics con el Gmail de la Dra. (Sergio, paso 8).
