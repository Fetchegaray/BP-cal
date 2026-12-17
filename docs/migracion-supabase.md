# BP-cal en Supabase

Desde la versión 2.0.0, BP-cal guarda en Supabase cuando hay sesión iniciada, y en el navegador (IndexedDB) cuando no la hay.

## Cómo está armado
- **Mismo proyecto de Supabase que Previsión meteorológica,** para compartir el inicio de sesión: la cuenta (Supabase Auth), la contraseña inicial obligatoria (`public.profiles.must_change_pw`) y el segundo factor son los mismos.
- **Base propia:** el esquema `bpcal`, con `empresas`, `miembros`, `autoalta`, `remolcadores`, `calculos`, `config` y `registro`. No se expone por la API: la app entra solo por las funciones `public.bpcal_*` (security definer, segundo factor obligatorio).
- **Usuarios de meteo:** la primera vez que entran, `bpcal_entrar()` les crea una empresa de BP-cal por cada empresa de meteo (`empresas.org_meteo`), con el mismo rol. Se hace una sola vez por usuario (`autoalta`), así una baja en BP-cal no se deshace sola.
- **Certificados:** bucket privado `bpcal-certificados`, ruta `<empresa_id>/<remolcador_id>/certificado.<ext>`.
- **SQL:** `prevision-datos/supabase/014_bpcal.sql` y `015_bpcal_ayuda_buques.sql` (ayuda, últimos movimientos e importación de buques de meteo).
- **Ayuda con IA:** función de Supabase `ayuda-bpcal` (`prevision-datos/supabase/functions/ayuda-bpcal`), copia de `ayuda` de meteo con las reglas de BP-cal. Lee `docs/manual.md` publicado en GitHub Pages; por eso el manual tiene que estar al día. Además redefine `app.otra_empresa`, `adm_usuario_baja` y `seg_eventos` de meteo para tener en cuenta a los usuarios de BP-cal.

## En la app
- `AlmacenSupabase` (bloque «SESIÓN Y BASE» de `index.html`) cumple la misma interfaz que `AlmacenLocal`. Al iniciar sesión se cambia `Almacen` y se vuelve a leer todo (`recargarDatos()`).
- «ultimo» (la pantalla de la última vez) sigue en el navegador, para no escribir en la base en cada cambio.
- Si `bpcal_entrar` no existe (no se ejecutó el SQL), la app avisa y trabaja en el navegador.
- La sesión se guarda con la clave `bpcal-sesion`, separada de la de meteo, para que las dos apps no se pisen al renovar el token.

## Funciones
| Función | Para qué |
|---|---|
| `bpcal_entrar()` | Contexto: usuario, empresas, rol, contraseña inicial pendiente. Crea el acceso de los usuarios de meteo. |
| `bpcal_flota(emp)` · `bpcal_remolcador_guardar(emp, p)` · `bpcal_remolcador_borrar(emp, id)` | Flota. Borrar devuelve la ruta del certificado para quitar el archivo. |
| `bpcal_calculos(emp)` · `bpcal_calculo_guardar(emp, p)` · `bpcal_calculo_borrar(emp, id)` | Cálculos guardados. |
| `bpcal_config_leer(clave)` · `bpcal_config_guardar(clave, valor)` | Preferencias por usuario (tabla Te). |
| `bpcal_adm_usuarios` · `_usuario_alta` · `_usuario_editar` · `_usuario_clave` · `_usuario_baja` | Usuarios de la empresa (titular y administrador). |
| `bpcal_adm_empresas` · `_empresa_alta` · `_empresa_editar` · `_empresa_borrar` | Empresas (administrador de la plataforma). |
| `bpcal_adm_registro(emp, n)` | Últimos movimientos de la empresa. |
| `bpcal_ayuda_preparar` · `_registrar` · `_votar` · `_kb` | Ayuda: acceso y cupo, registro, votos y conocimiento para la búsqueda sin IA. |
| `bpcal_ayuda_admin` · `_kb_guardar` · `_kb_borrar` · `_descartar` | Aprendizaje de la ayuda (administrador de la plataforma). |
| `bpcal_meteo_buques(emp)` | Buques de las empresas de meteo del usuario, con «importado» si ya están en la flota (`datos.meteo_id`). |
| `confirmar_cambio_clave()` | La de meteo: confirma el cambio de la contraseña inicial. |

## Servidor (VPS), pendiente para la migración
- Sumar supabase-js, jsPDF y jsPDF-AutoTable a `VENDOR` en `build.mjs`, sin CDN.
- Agregar la ruta de BP-cal al portero y a `nginx-sitio.conf`.
- La CSP no necesita sitios nuevos además de Supabase.
