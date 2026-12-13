# Paso de BP-cal a Supabase

Hoy BP-cal guarda todo en el navegador (IndexedDB). Cuando Fernando lo pida, se pasa a la misma base de Supabase de «Previsión meteorológica». Así la flota, los certificados y los cálculos quedan por empresa, con el mismo inicio de sesión y el mismo doble factor.

## Qué cambia
1. **Base:** se ejecuta el SQL de `supabase/borrador_bpcal.sql`, renumerado como la migración siguiente de `prevision-datos/supabase/` (por ejemplo `014_bpcal.sql`), después de ajustarlo a las funciones de empresa y doble factor del esquema `app`.
2. **Archivos:** se crea el bucket privado `bpcal-certificados`. La ruta de cada archivo es `<empresa_id>/<remolcador_id>/<nombre>`.
3. **App:** se escribe `AlmacenSupabase` con las mismas funciones que `AlmacenLocal` y se cambia la línea `const Almacen=AlmacenLocal;`. El resto del código no se toca.
4. **Pasaje de datos:** la primera vez que alguien entra con sesión y tiene datos locales, la app ofrece subirlos (flota, certificados y cálculos) y después los deja en el navegador como copia.

## Interfaz que tiene que cumplir `AlmacenSupabase`

| Función | Local (hoy) | Supabase |
|---|---|---|
| `listarRemolcadores()` | IndexedDB `remolcadores` | `select` de `app.bpcal_remolcadores` |
| `guardarRemolcador(t)` | `put` | `upsert` |
| `borrarRemolcador(id)` | borra remolcador y certificado | `delete` + borrar el archivo del bucket |
| `guardarCertificado(id, blob, nombre)` | `put` en `certificados` | `storage.upload` y guardar la ruta en el remolcador |
| `leerCertificado(id)` | devuelve `{blob, nombre}` | `storage.download` y devuelve lo mismo |
| `listarCalculos()` / `guardarCalculo(c)` / `borrarCalculo(id)` | `calculos` | `app.bpcal_calculos` |
| `leerConfig(k)` / `guardarConfig(k, valor)` | `config` | `app.bpcal_config` por usuario |
| `nombre` | «en este equipo» | nombre de la empresa |

## Consumo de recursos
- Los cálculos se guardan como un JSON chico, de pocos kB.
- Los certificados son el único peso real. Cada uno tiene un tope de 15 MB y se descarga solo cuando se pide verlo.
- No hay cálculos del lado del servidor: todo sigue corriendo en el navegador.
- El último estado de la pantalla («ultimo») sigue guardándose en el navegador. No va a la base, para no escribir en cada cambio.

## Servidor (VPS)
- Sumar jsPDF y jsPDF-AutoTable a `VENDOR` en `build.mjs`, sin CDN.
- Agregar la ruta de BP-cal al portero y a `nginx-sitio.conf`.
- La CSP no necesita sitios nuevos además de Supabase.
