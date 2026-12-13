# BP-cal · reglas del proyecto

Herramienta web de Fernando Etchegaray para calcular el bollard pull requerido: remolque en mar, remolque en río y maniobras en puerto, con convoy, líneas y flota. Es la **segunda herramienta del paquete** que va a publicar junto con «Previsión meteorológica» (repositorios `Fetchegaray/prevision-meteo` y `Fetchegaray/prevision-datos`). Usa el mismo formato y estilo.

Hoy se publica en GitHub Pages y guarda todo en el navegador (IndexedDB). Más adelante va a pasar a Supabase y al VPS del paquete, con el mismo inicio de sesión.

## Estructura
- `index.html`: la app entera (HTML, CSS y un solo `<script>`).
- `docs/manual.md`: método de cálculo y uso. Lo puede usar un asistente de ayuda.
- `docs/migracion-supabase.md` y `supabase/borrador_bpcal.sql`: el paso a Supabase. **No ejecutar** hasta que Fernando lo pida.
- `CHANGELOG.md` y `VERSION`.

## Reglas de código
- **Datos:** todo pasa por el objeto `Almacen` (bloque «ALMACÉN»). Ninguna otra parte del código toca IndexedDB, localStorage ni la red para guardar. Para pasar a Supabase se escribe `AlmacenSupabase` con la misma interfaz y se cambia una línea.
- **Seguridad:** escapar con `esc()` todo texto de usuario que vaya a HTML. No usar código en línea (`onclick=`, `<script>` extra). Validar tipo y tamaño de los archivos subidos (certificados: PDF o imagen, hasta 15 MB).
- **Gráficos:** en SVG, con colores explícitos (`palPantalla()` en pantalla, `PAL_PDF` en el informe), para que se exporten igual al PDF.
- **Cálculo:** cualquier coeficiente o criterio nuevo tiene que quedar explicado en la pestaña Método y en `docs/manual.md`, con su referencia. Los valores aproximados se marcan como tales y se pueden editar.

## Checklist de cada cambio
1. **Versión:** subir `VERSION` y `APP_VERSION` en `index.html`.
2. **Registro:** agregar la entrada `## [x.y.z] · AAAA-MM-DD` en `CHANGELOG.md`, con las secciones Agregado / Cambiado / Corregido / Seguridad / Servidor / Base de datos.
3. **Probar:**
   - Sintaxis del script.
   - Navegador automático (Playwright) en los tres modos, Convoy con arrastre, Flota con certificado, PDF y recarga de la página.
4. **Publicar:**
   - Commit con la atribución y push a `main`.
   - Agregar la fila con el commit en «Commits de cada versión».
   - Verificar en GitHub Pages en la pestaña de Fernando.
5. **Manual:** actualizar `docs/manual.md` si cambia algo que el usuario ve.

## Estilo
- Textos en **español rioplatense**, claros y sin jerga.
- Fernando prefiere ver y validar antes de cambiar algo que funciona. Ante decisiones de diseño, preguntar.
