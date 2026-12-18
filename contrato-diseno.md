# Contrato de diseño — Dra. Laura Alejandra Pérez

Dirección: **consultorio boutique, cálido y limpio**. Sale del logo oficial (monograma "LP" dorado con perfil de rostro, sobre blanco cálido, en `_marca/logo-original.jpg`). Colores medidos del logo el 2026-12-08: dorado #BB975B / #BF9B5F, dorado claro #D4B074 / #DEBB81, fondo #F8F7F5. Nada de degradados, brillos dorados falsos, tarjetas con ícono genérico, contadores ni estrellas.

Sin sello de IA: ver skill web-sin-sello-ia. En concreto: sin etiquetas en mayúsculas encima de los títulos, sin palabras en cursiva o de otro color dentro de títulos, sin cajas de cifras, sin vidrio, sin cintas infinitas.

## Color (tokens en assets/css/styles.css)
| Token | Valor | Uso |
|---|---|---|
| --cream | #F8F7F5 | fondo base (el mismo del logo) |
| --blush | #F0EBE3 | secciones alternas, fondos de fotos (arena clara) |
| --blush-2 | #E2D6C2 | líneas y bordes cálidos |
| --gold | #BB975B | dorado del logo: líneas, números, íconos (no texto pequeño) |
| --gold-ink | #7F6233 | enlaces y texto en dorado (contraste AA sobre crema) |
| --cocoa | #3B3023 | fondo oscuro (banda de agenda, pie, botones) |
| --ink | #2B241C | texto principal |
| --muted | #6A5F52 | texto secundario |

## Tipografía (guardadas en assets/fonts, sin cargar de Google)
- Títulos: **Bodoni Moda** 400/500, siempre con tamaño óptico 11 (`font-optical-sizing: none` + `"opsz" 11`): con el tamaño óptico automático los trazos finos desaparecen en títulos grandes. Por qué: el monograma "LP" del logo es una didona de alto contraste; Bodoni Moda es esa misma familia. No es la serif "de siempre" (no está en la lista prohibida) y se eligió por el logo.
- Texto e interfaz: **Hanken Grotesk** 400/500/600, 1.0625rem, interlineado 1.6, máx. 62ch.
- Tamaños: h1 clamp(2.3rem, 5.2vw, 4.2rem); h2 clamp(1.8rem, 3.4vw, 2.8rem); h3 1.2rem Hanken 600.
- La línea "Armonización facial" del logo se usa solo en el logo (mayúsculas espaciadas), nunca como etiqueta sobre títulos.

## Espaciado y forma
- Escala 4/8/12/16/24/32/48/72/112 px. Secciones 112 px escritorio / 72 px celular.
- Ancho máximo 1180 px, gutter 24 px (18 px celular).
- Fotos con esquinas de 14 px (rostro, suavidad); botones en píldora (999 px) porque son pocos y deben verse tocables.
- Listas de servicios como filas con línea fina --blush-2, no tarjetas con ícono.

## Componentes
- Botón primario: fondo --cocoa, texto crema; hover un poco más claro y se levanta 1 px; foco con anillo --gold 2 px.
- Botón secundario: borde 1 px --cocoa, transparente.
- Fila de servicio: nombre en Bodoni + descripción corta + flecha; hover desplaza la flecha 4 px.
- Resultado: foto con pie de foto; las fotos de pacientes llevan nota "Resultados de pacientes de la Dra. Laura. Varían en cada persona".
- FAQ: <details>/<summary> nativos.
- WhatsApp: botón flotante en escritorio, barra fija abajo en celular.

## Capa legal dentro del diseño
- Aviso de cookies: franja inferior sólida color --cocoa, texto crema, botones "Aceptar" y "Rechazar" del mismo tamaño (los dos en píldora con borde), enlace a la política. En celular queda encima de la barra de WhatsApp.
- Formulario de agenda (desde 2026-12-18): tarjeta crema sobre fondo arena; campos de 50 px con borde --blush-2 y foco dorado; momentos como píldoras (marcada = --cocoa); casilla de autorización sin marcar con enlace a la política (plantilla 2) y error en texto, no en color solamente. No guarda datos: arma el mensaje y abre WhatsApp.
- Resultados: fotos de antes y después completas (nunca recortadas), en columnas; filtros en píldora con el número de casos.
- Pie legal: línea inferior en el pie oscuro con nombre legal, NIT, dirección, teléfono, correo y enlaces "Política de tratamiento de datos" y "Configurar cookies".

## Estados
- Marca: monograma recortado del logo (`assets/img/marca-monograma.png`) en la cabecera junto al nombre; logo circular completo en el pie; ícono de pestaña = logo circular.
- Imágenes: fondo --blush mientras cargan; `loading="lazy"` salvo la del hero.
- Sin JS: todo el contenido visible (las entradas animadas solo se activan si hay JS).
- `prefers-reduced-motion`: sin animaciones.
- Error: página 404 propia con regreso al inicio y WhatsApp.
- Datos faltantes: marca visible "PENDIENTE" en color --gold-ink sobre --blush, nunca datos inventados.
