# Registro de cambios · BP-cal

Cada versión indica qué cambió en la **app** y, cuando corresponda, en la **base de datos** (SQL de Supabase) y en el **servidor**.

**Numeración `MAYOR.MENOR.CORRECCIÓN`:**
- **MAYOR:** cambia la forma de trabajar o hay que migrar datos.
- **MENOR:** funciones nuevas.
- **CORRECCIÓN:** arreglos y ajustes chicos.

El commit de cada versión figura al final, en «Commits de cada versión».

---

## [2.8.0] · 2026-12-23
### Agregado
- **Preguntas sugeridas** en el Asistente, según lo que tenés abierto. Se contestan con el manual y no gastan cupo de IA.
### Cambiado
- El asistente usa **Cloudflare Workers AI** (plan gratuito, modelo Gemma 4 26B). El cupo de la IA es uno solo para Previsión meteorológica, BP-cal y Stab, y se renueva a las 21 h.
- A la IA se le manda lo mínimo: las secciones del manual que tienen que ver con la pregunta, la pantalla resumida y la conversación anterior solo si la pregunta la continúa.
- La búsqueda en el manual entiende sinónimos y da más peso a las palabras que importan. Si no encuentra una respuesta clara, lo dice y sugiere secciones parecidas.
- Las preguntas que ya tienen una respuesta aprendida igual se contestan sin usar la IA. Si la IA no responde, la ayuda busca en el manual.
- Manual: «Líneas» se dividió en tres secciones, y se agregaron cómo se calcula el BP y cómo ver si alcanza el de un remolcador.
### Seguridad
- A la IA ya no se le manda el nombre de la empresa.
### Servidor
- Función `ayuda-bpcal` nueva (repositorio `prevision-datos`), publicada en Supabase. Usa `CF_ACCOUNT_ID` y `CF_API_TOKEN`.
### Base de datos
- Sin cambios.

## [2.7.0] · 2026-12-22
### Agregado
- **Módulos por usuario:** el administrador de la empresa elige qué usa cada persona (Remolque en mar, en río, Maniobra en puerto y Remolcadores), dentro de lo que tiene habilitado la empresa.
### Cambiado
- Los permisos salen de la **Consola master**. Todos conservan el acceso que tenían.
- Estar en Previsión meteorológica ya no da acceso solo a BP-cal: se da por separado.
- Las empresas se crean y se cambian solo en la Consola master.
### Seguridad
- La base también controla los módulos al guardar y borrar cálculos y remolcadores.
### Base de datos
- `020_master_bpcal_meteo.sql` (repositorio `prevision-datos`).

## [2.6.0] · 2026-12-21
### Agregado
- **Número y color propios para cada cabo,** iguales en el dibujo, la lista y el informe PDF (en el PDF, la tabla lleva el número).
- **Elegir un cabo** desde la lista o tocándolo en el dibujo, donde queda resaltado.
- **Copiar material y MBL** a los otros cabos del mismo remolcador, en abarloado y empuje.
### Cambiado
- **La tabla de líneas pasa a ser una lista con detalle:** a la izquierda, cada cabo con lo que necesita, su MBL y su estado; a la derecha, el detalle del elegido con una barra por criterio. En el celular, el detalle se abre debajo del cabo. Ya no hay que correr la tabla de costado.
- **El estado ya no tapa el color del cabo:** se muestra con el borde y un símbolo (✓ cumple, ✕ no cumple, ? falta el MBL).
- Al cargar un MBL, Tab o Enter pasan al siguiente.
### Base de datos
- Sin cambios.
### Servidor
- Sin cambios.

## [2.5.0] · 2026-12-21
### Agregado
- **Puntos de firme de los cabos del abarloado y de las trincas de empuje:** se arrastran en el dibujo del convoy, tanto en el remolcado como en el remolcador, y se guardan con el cálculo. Doble clic en un punto lo vuelve a su lugar.
- **Aviso «Mal orientado»** cuando un spring queda de forma que no puede tomar el tiro.
### Cambiado
- **Mismo criterio de MBL para todas las líneas** (cable, pennant, bridas, cabos, springs y trincas), en mar, río y puerto. La tabla y el informe PDF muestran por separado el **MBL por la maniobra** (factor × tensión con la fuerza de la maniobra), que define si alcanza, y el **MBL IMO / DNV** (según el BP certificado), como referencia. Antes, los cabos de gancho, proa, abarloado y las trincas se calculaban con el BP pleno del remolcador, así que el MBL que define «Alcanza» puede bajar.
- En abarloado y trincas, para que alcance, el MBL además tiene que superar la tensión con el remolcador a BP pleno.
- En abarloado y trincas, el valor IMO / DNV se aplica por analogía, porque la norma no da fórmula para esas líneas.
- Las defensas se siguen calculando con los cabos a BP pleno.
- En los springs con puntos de firme movidos a mano, la tensión y el MBL requerido salen del ángulo real del cabo. Sin mover los puntos se usa la posición de siempre.
### Base de datos
- Sin cambios: los puntos se guardan con el convoy de cada cálculo.
### Servidor
- Sin cambios.

## [2.4.0] · 2026-12-21
### Agregado
- **Punto móvil en el gráfico polar:** el punto de fuerza máxima se puede arrastrar y se mueve siempre sobre la curva de BP. Muestra el BP y el ángulo del lugar donde se suelta, con una línea desde el centro. El máximo queda marcado con un círculo hueco. Se maneja también con las flechas del teclado (Mayús = de a 10°), y con doble clic o la tecla Inicio vuelve al máximo. El ángulo elegido se mantiene al cambiar datos y vuelve al máximo al cambiar de modo.
### Cambiado
- El informe PDF sigue mostrando el máximo.
### Base de datos
- Sin cambios.
### Servidor
- Sin cambios.

## [2.3.0] · 2026-12-21
### Agregado
- **Factor de seguridad del cable en Flota:** el propio de cada cable (por ejemplo, 1:5), que define su carga de trabajo, MBL ÷ factor.
- **Tres verificaciones de las líneas de remolque de mar,** cada una con su margen en % y la cuenta: para la operación, carga de trabajo del cable y criterio IMO / DNV.
### Cambiado
- El cable de mar (y su pennant y bridas) ya no se da por bueno o malo solo con el criterio IMO / DNV, que depende del BP certificado. Ahora alcanza si cumple el **factor de seguridad de la operación** sobre la tensión de diseño y si la tensión no supera la **carga de trabajo del cable**. El criterio IMO / DNV queda como referencia y aviso.
- El factor de seguridad del convoy pasa a llamarse «Factor de seguridad de la operación» y en mar se aplica también al cable de remolque.
### Base de datos
- Sin cambios: el factor del cable se guarda en `datos`, junto con el resto del cable.
### Servidor
- Sin cambios.

## [2.2.0] · 2026-12-21
### Agregado
- **Cable de remolque en Flota:** cada remolcador guarda el cable de su guinche (material, diámetro, MBL, largo a bordo y peso sumergido).
- **Pedido del cable en el convoy:** si un remolcador de la flota trabaja con guinche y no tiene el cable cargado, el convoy lo pide. Se carga ahí mismo y queda guardado en la flota, o se sigue con el **cable ideal** (MBL mínimo DNV / IMO, largo 1800 × BP / MBL y peso sumergido estimado). Sin dato, siempre se usa el ideal y se marca.
- **Largo filado por tramo:** mar / costa y, opcional, río / canal, cada uno con su profundidad mínima. Sin filado cargado se toma el más largo que no toca fondo, hasta el cable a bordo.
- **Puerto, cantidad de remolcadores según manga y eslora:** 2 (proa y popa); 3 cuando la manga supera 48 m o la eslora supera 300 m, con el tercero empujando de través. Límites editables.
### Cambiado
- **Cable de mar:** el mínimo 1800 × BP / MBL se verifica contra el cable a bordo y la catenaria contra el largo filado de cada tramo. Antes se usaba el largo total para la catenaria, y por eso el cable parecía siempre largo y con riesgo de tocar fondo. El dibujo muestra el largo filado.
- **Maniobra de puerto:** los remolcadores de proa y popa toman por los panamá de proa y popa y tiran a unos 90° desde la banda de afuera. En punteado se dibuja su posición en línea durante la aproximación. El de través empuja desde afuera y toma un tercio de la fuerza. Ya no se propone empujar con proa y popa: si viento y corriente alejan el buque del muelle, se avisa que lo arriman sus cabos y máquinas (o el de través).
- Las flechas de fuerza en puerto quedan separadas del dibujo y de sus textos.
### Corregido
- Al editar un remolcador en Flota ya no se pierden datos guardados aparte (por ejemplo, el enlace con el buque de Previsión meteorológica).
### Base de datos
- Sin cambios: el cable se guarda en la columna `datos` del remolcador.
### Servidor
- Sin cambios.

## [2.1.1] · 2026-12-17
### Corregido
- El panel de ayuda ya no queda unos píxeles cortado a la izquierda en pantallas angostas.
- El manual nombraba todavía «Cuenta» en dos lugares donde ahora es «Herramientas».

## [2.1.0] · 2026-12-17
### Agregado
- **Ayuda, igual que en Previsión meteorológica:** botón «?» (en el celular, «Ayuda» en el menú) con cuatro partes:
  - **Asistente con IA** (con sesión): responde con el manual, lo aprendido y la pestaña que estás viendo, y propone botones para ir a una pestaña o a una parte del manual. Sin sesión, o si la IA no responde, busca en el manual. Hasta 60 preguntas por día.
  - **👍 / 👎:** lo que sirvió pasa a ser conocimiento; lo que no, queda para revisar con la corrección del usuario.
  - **Manual** con índice, buscador y descarga, y **Novedades** (este registro).
  - **Aprendizaje** (administrador de la plataforma): consultas para revisar, estadística de 30 días y edición del conocimiento.
- **Traer buques de Previsión meteorológica** (Flota): con usuario en las dos apps, se eligen los buques de las empresas de meteo, se revisa el tipo y se carga el BP certificado. Quedan con nombre, tipo y MMSI, y no se repiten.
- **Herramientas → Cuenta y usuarios**, armada como en Previsión meteorológica: empresas con el botón «Usuarios» para administrar los de cualquier empresa (administrador de la plataforma), selector de empresa arriba de los usuarios y **últimos movimientos** de la empresa (altas, bajas, roles, contraseñas, cambios de empresa y borrados), con fecha y quién.
### Cambiado
- La pestaña «Cuenta» pasa a llamarse **Herramientas**, y se suma la pestaña **Ayuda** al menú.
### Seguridad
- La ayuda y la importación pasan por funciones con segundo factor. El conocimiento y las consultas de BP-cal están en el esquema `bpcal`, aparte de los de meteo. Solo se ven los buques de las empresas de meteo de las que el usuario forma parte, y solo los traen los roles que escriben.
### Base de datos
- SQL nuevo **`prevision-datos/supabase/015_bpcal_ayuda_buques.sql`**, después de 014.
- Función de IA nueva **`ayuda-bpcal`** (`prevision-datos/supabase/functions/ayuda-bpcal`), que usa la misma clave `ANTHROPIC_API_KEY` que la de meteo y lee el manual de `docs/manual.md` publicado.
### Servidor
- Sin cambios.

## [2.0.0] · 2026-12-17
### Agregado
- **Inicio de sesión con segundo factor,** con la misma cuenta de Previsión meteorológica (mismo correo, contraseña y código de la app de autenticación). Pantalla de ingreso con activación del segundo factor por QR y cambio obligatorio de la contraseña inicial. «Mantener la sesión en este equipo» y cierre solo después de 8 horas sin uso.
- **Empresas y usuarios propios de BP-cal:** los usuarios de Previsión meteorológica reciben su empresa la primera vez que entran, con el mismo rol. Los demás los da de alta el titular o el administrador de la empresa. Roles: titular, administrador, planificador y lectura.
- **Pestaña Cuenta:** sesión y empresa (con selector si hay varias), cambio de contraseña, usuarios de la empresa (alta, rol, nombre, contraseña inicial, reinicio del segundo factor y baja) y, para el administrador de la plataforma, empresas de BP-cal (alta con titular, edición, baja y borrado).
- **Subir los datos del navegador:** al ingresar, si hay remolcadores o cálculos guardados sin sesión, la app ofrece subirlos a la empresa (también desde Cuenta).
- En Guardados se ve quién guardó cada cálculo.
### Cambiado
- **Con sesión, todo se guarda en la base** de la empresa: flota, certificados, cálculos y tabla Te (esta, por usuario). Lo ve todo el equipo desde cualquier equipo. Sin sesión sigue guardándose en el navegador, como antes.
- El encabezado muestra dónde se guardan los datos y la sesión, con «Ingresar» o «Salir».
- Con rol de lectura, los botones de guardar, editar y borrar quedan deshabilitados u ocultos.
### Corregido
- Los errores al guardar un cálculo o borrar un remolcador o un cálculo ahora se avisan; antes se perdían sin mensaje.
- Los identificadores nuevos son siempre uuid (también en navegadores sin `crypto.randomUUID`). Los respaldos viejos con otros identificadores se convierten al cargarlos.
### Seguridad
- La base de BP-cal es un esquema aparte (`bpcal`) que no se expone por la API: la app usa solo funciones que exigen el segundo factor y la contraseña inicial ya cambiada, y controlan empresa y rol. Las tablas tienen seguridad por fila y la política `mfa_obligatorio`.
- Los certificados van a un bucket privado (`bpcal-certificados`), en una carpeta por empresa. Solo los ve la empresa, y solo la suben o la borran los roles que escriben.
- Un correo que ya tiene cuenta en otra empresa solo lo suma el administrador de la plataforma. La contraseña y el segundo factor de una cuenta que también se usa en Previsión meteorológica o en otra empresa solo los cambia el administrador de la plataforma.
- Supabase se carga con verificación de integridad (SRI), igual que en Previsión meteorológica.
### Base de datos
- SQL nuevo **`prevision-datos/supabase/014_bpcal.sql`**, que se ejecuta en Supabase → SQL Editor después de 013. Reemplaza al borrador `supabase/borrador_bpcal.sql`, que se quita. Sin ejecutarlo, la app avisa que la base no está instalada y sigue guardando en el navegador.
### Servidor
- Sin cambios. Al pasar al VPS hay que sumar supabase-js, jsPDF y jsPDF-AutoTable a `VENDOR` y la ruta de BP-cal al portero y a `nginx-sitio.conf` (ver `docs/migracion-supabase.md`).

## [1.2.0] · 2026-12-13
### Agregado
- **Banda del abarloado:** se elige si el remolcador va a babor o a estribor del remolcado. Con 2 remolcadores, el segundo va del otro lado.
- **Spring de popa** en el abarloado, el que trabaja al dar atrás.
- **Defensas de cubierta (abarloado):** energía de contacto (PIANC WG33 / OCIMF STS), compresión por los cabos, roce y corte. Recomienda diámetro, cantidad, separación y ubicación de cubiertas de tractor rellenas con cabos, y el MBL del amarre de cada una. Las defensas se ven en el dibujo y en el informe PDF. Datos editables: velocidad de contacto, roce, rendimiento de la cubierta y diámetro máximo disponible.
- **Desplazamiento del remolcador** en Flota, para la energía de contacto. Si no se carga, se estima por la eslora.
### Cambiado
- **Dibujo de los cabos:** cada cabo tiene su color, número y borde claro, y se dibuja encima de los cascos. Hay una lista con nombre y tensión arriba a la derecha. Los cabos del abarloado salen de bitas en cubierta y no del borde, y el remolcador queda separado por las defensas.

## [1.1.0] · 2026-12-13
### Agregado
- **Normas y referencias** a la vista en todas las pestañas: DNV-ST-N001, IMO MSC/Circ.884, reglas DNV de remolcadores, ITTC-57 y Denny–Mumford, OCIMF y PIANC. Al pasar el mouse sobre cada una se ve qué parte del cálculo o del gráfico sale de ella. Los criterios prácticos no normativos están marcados aparte. El informe PDF también lista las referencias.
- **Ayuda al pasar el mouse** (o al entrar al campo con el teclado o el dedo) en todos los datos a cargar: cálculo, coeficientes, tabla Te, flota, convoy, remolcadores y líneas. Cada ayuda dice qué es el dato y trae un ejemplo.
- **Desplazamiento (opcional)** del remolcado: si se carga, el Cb se calcula solo (Δ / (L × B × T × densidad)).
### Cambiado
- La ayuda de «Altura expuesta de frente» explica cómo armarla: puntal − calado + altura de carga.

## [1.0.0] · 2026-12-13
### Agregado
- **Cálculo del bollard pull mínimo** para tres maniobras:
  - **Remolque en mar:** criterio DNV-ST-N001, con condiciones de diseño predefinidas (mar abierto, costero con ventana, restringido) o personalizadas. Caso A: sostener a velocidad cero con viento, corriente y olas. Caso B: tránsito con calma.
  - **Remolque en río:** remontar a una velocidad sobre el fondo contra corriente y viento, y sostener posición, con corrección por poca profundidad.
  - **Maniobra en puerto:** viento y corriente de través con ángulo, Cd de corriente según profundidad/calado, margen dinámico, eficiencia de la maniobra, reparto proa/popa y verificación de frenado.
- **Resistencias:** viento, casco (ITTC-57 y forma), hélices trabadas o libres y deriva media de olas. Hay coeficientes por tipo de remolcado (buque fino, buque lleno, barcaza, pontón), editables.
- **Eficiencia Te** por BP y altura de ola, con tabla editable (valores por defecto aproximados a GL Noble Denton 0030/ND).
- **Gráficos:** fuerzas por componente, polar por ángulo y BP según la velocidad de remolque (o según el viento en puerto), con la flota marcada.
- **Convoy:**
  - Dibujo a escala en planta con vectores de fuerza.
  - Propuesta automática, o configuración manual arrastrando remolcadores y puntos de amarre.
  - Maniobras: abarloado (acoderado), empuje, tiro de proa, tiro de popa con gancho, tiro de popa con guinche y remolcador de cola, de 1 a 8 remolcadores, en paralelo o con remolcador de cola. En puerto, lado del muelle.
- **Líneas:**
  - Tensión por línea y MBL requerido: DNV / IMO MSC/Circ.884 en mar, con pennant y brida de fibra; factor editable en río y puerto.
  - Largo mínimo del cable de remolque y catenaria contra la profundidad mínima.
- **Flota:** alta de remolcadores con BP certificado, fechas de prueba y vencimiento, y certificado adjunto (PDF o imagen) para ver y descargar. Verificación de qué remolcadores o combinaciones alcanzan.
- **Guardados:** cálculos con su convoy, y respaldo completo (flota, certificados, cálculos y tabla Te) en un archivo para pasar a otra PC.
- **Informe PDF** con datos, fuerzas por caso, flota, gráficos y convoy.
- **Método:** explicación de las fórmulas, los criterios y el alcance.
### Base de datos
- Sin base: todo se guarda en el navegador (IndexedDB). El borrador `supabase/borrador_bpcal.sql` queda listo para cuando se pase a Supabase; no se ejecuta todavía.
### Servidor
- Sin cambios. Bibliotecas externas: jsPDF y jsPDF-AutoTable desde cdnjs, y fuentes de Google. Al migrar al VPS hay que sumarlas a `VENDOR` y a la CSP.

---

## Commits de cada versión

| Versión | Commit |
|---|---|
| 2.7.0 | 27f45cb |
| 2.6.0 | bffbf3c |
| 2.5.0 | c0c1907 |
| 2.4.0 | 52290c6 |
| 2.3.0 | 15181bd |
| 2.2.0 | 54f9402 |
| 2.1.1 | 49b55d6 |
| 2.1.0 | 4216d50 |
| 2.0.0 | 7c54b64 |
| 1.2.0 | b20e097 |
| 1.1.0 | 5b038a6 |
| 1.0.0 | 89f9c3d |
