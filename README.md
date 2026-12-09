# Web Dra. Laura Alejandra Pérez

Armonización facial en Bogotá. Sitio estático generado con `ruby build.rb` → `sitio/`.
Para actualizar: `zip -qr subir.zip build.rb contenido.rb assets sitio *.md .gitignore .github` y subirlo en GitHub (Add file → Upload files). El flujo `.github/workflows/deploy.yml` lo descomprime y publica `sitio/` en GitHub Pages.
