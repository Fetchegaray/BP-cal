# Manual de BP-cal

## Para qué sirve
BP-cal estima el **bollard pull (BP) mínimo** que necesita un remolcador, o un grupo de remolcadores, para tres maniobras: remolque en mar, remolque en río y maniobra en puerto. También propone o permite dibujar la configuración del convoy, verifica las líneas y compara contra la flota propia.

Es una herramienta de planificación. No reemplaza el cálculo aprobado por la sociedad de clasificación o el surveyor de garantía.

## Ayudas y referencias
- **Ayuda:** el botón «?» abajo a la derecha (en el celular, «Ayuda» en el menú) abre el panel de ayuda, con cuatro partes:
  - **Asistente:** escribí la pregunta como te salga. Con la sesión iniciada responde un asistente con IA que usa este manual, lo que fue aprendiendo y la pestaña que estás viendo; puede proponer botones para ir directo a una pestaña o a una parte del manual. Sin sesión, o si la IA no está disponible, busca en el manual. Hay un límite de 60 preguntas por día y por persona a la IA, y un cupo general que se renueva a las 21 h. Las preguntas sugeridas se contestan con el manual y no gastan cupo.
  - **👍 Sirvió / 👎 No sirvió:** con 👍 la respuesta queda como conocimiento para las próximas consultas. Con 👎 podés escribir lo que esperabas y queda para que el administrador la revise.
  - **Manual:** este mismo manual, con índice y buscador. También se puede descargar.
  - **Novedades:** qué cambió en cada versión.
  - **Aprendizaje** (solo el administrador de la plataforma): consultas marcadas con 👎 para revisar, estadística de los últimos 30 días y las respuestas aprendidas, para corregirlas, desactivarlas o agregar nuevas.
- Al pasar el mouse sobre cualquier dato a cargar (o al tocarlo en el celular) aparece qué es y un ejemplo.
- Debajo de las pestañas está la franja **Normas y referencias**: DNV-ST-N001, IMO MSC/Circ.884, reglas DNV de remolcadores, ITTC-57 y Denny–Mumford, OCIMF y PIANC. Al pasar el mouse sobre cada una se ve qué parte del cálculo sale de ella. Los criterios prácticos que no son de norma están marcados aparte y se pueden editar.

## Pestañas
- **Cálculo:** datos del remolcado, condiciones de diseño y coeficientes. El resultado se actualiza solo. Muestra el BP mínimo, los casos verificados, la tabla de fuerzas, los gráficos y qué remolcadores de la flota alcanzan. Desde acá se guarda el cálculo y se arma el informe PDF.
- **Convoy:** dibujo a escala en planta. Con «Propuesta automática», la herramienta elige maniobra, cantidad de remolcadores y cuáles de la flota usar. Con «Manual» elegís todo vos. Los remolcadores y los puntos de firme de los cabos (círculos vacíos) se pueden arrastrar; al mover algo, la configuración pasa a manual. «Rehacer propuesta» vuelve a la automática.
- **Flota:** alta, edición y baja de remolcadores, con su BP certificado, fechas y el certificado adjunto (PDF o imagen, hasta 15 MB) y el **cable de remolque** del guinche (material, diámetro, MBL, largo a bordo, peso sumergido y factor de seguridad propio del cable). Desde la lista se ve o se descarga. Si también usás Previsión meteorológica, desde acá traés sus buques (ver «Traer buques de Previsión meteorológica»). También está el respaldo: descargar y cargar un archivo con la flota, los certificados y los cálculos.
- **Guardados:** cálculos guardados, para abrir, sacar el PDF o borrar.
- **Método:** resumen de las fórmulas y criterios.
- **Herramientas:** cuenta y usuarios: sesión, empresa, cambio de contraseña, empresas de BP-cal (administrador de la plataforma), usuarios de la empresa y últimos movimientos (titular y administrador).
- **Ayuda:** abre el panel de ayuda (en la computadora también está el botón «?»).

## Datos del remolcado
- **Tipo:** buque de formas finas, buque de formas llenas, barcaza con proa lanzada o pontón de proa y popa rectas. El tipo carga coeficientes típicos (Cb, factor de forma, Cp, Cd de viento, reflexión de olas), que se pueden cambiar en «Coeficientes y eficiencia».
- **Eslora, manga y calado:** en la flotación. Si solo tenés la eslora total, usala: queda del lado seguro.
- **Desplazamiento (opcional):** si lo cargás, el Cb se calcula solo como Δ / (L × B × T × densidad).
- **Alturas expuestas:** de frente (puntal − calado + carga o superestructura, vista de proa) y de costado (promedio a lo largo de la eslora). Con ellas salen las áreas al viento. Ej.: 4,55 − 1,50 + 8,00 = 11,05 m.
- **Hélices:** si el remolcado tiene hélices, trabadas o girando libres, suman resistencia.

## Cómo calcula
`BP requerido = (Σ resistencias / Te) × (1 + margen)`

El bollard pull (BP) requerido se calcula sumando las resistencias, dividiendo por la eficiencia Te y agregando el margen. En mar y en río se calcula más de un caso y manda el que pide más BP (caso dominante): en mar, sostener con temporal o llegar a la velocidad de tránsito. Se ve en la pestaña **Cálculo**, con la tabla de fuerzas. Ver «Resistencias», «Casos» y «Eficiencia Te».

### ¿Puedo remolcar con el BP que tengo?
En **Cálculo**, cargá los datos del remolcado (buque, barcaza o pontón) y las condiciones de diseño. El **BP mínimo** es el que hace falta para remolcarlo, y ahí mismo se ve qué remolcadores de la flota alcanzan. Si el BP certificado del remolcador es menor que el BP mínimo, no alcanza para ese cálculo. Además de alcanzar el BP, las líneas tienen que cumplir: ver «MBL mínimo de cabos y cable».

### Resistencias
- **Viento:** `½ · 1,225 · Cd · A · V²`.
- **Casco:** `½ · ρ · V² · [(1+k) · Cf · S + Cp · B · T]`.
  - Cf: línea ITTC-57.
  - S: superficie mojada, por Denny–Mumford (`1,7·L·T + Cb·L·B`).
  - Cp · B · T: resistencia de forma, que en pontones y barcazas de proa recta es la mayor parte.
- **Hélices:** `½ · ρ · Cd · (π·D²/4) · n · V²`, con Cd 0,8 trabadas y 0,35 libres.
- **Olas (deriva media):** `ρ · g · Hs² · B · R² / 16`.
- **Poca profundidad (río):** la resistencia del casco se multiplica por `1 + (T/h)²`.
- **Corriente de través (puerto):** `½ · ρ · Cd · L · T · V²`. Cd crece al bajar la relación profundidad/calado: de 0,6 en aguas profundas a 3,0 con h/T = 1,1 (curvas tipo OCIMF).

### Casos
- **Mar:**
  - A, sostener a velocidad cero sobre el fondo con viento, corriente de proa y olas de diseño (criterio DNV-ST-N001, ex GL Noble Denton 0030/ND). Referencia para mar abierto: 20 m/s, 0,5 m/s y Hs 5 m.
  - B, llegar a la velocidad de tránsito con calma.
- **Río:**
  - A, remontar a la velocidad pedida sobre el fondo, contra corriente y viento.
  - B, sostener posición.
  - Margen por defecto: 15 %, para gobierno en curvas.
- **Puerto:**
  - A, sostener el buque de través, con margen dinámico (PIANC: 20 a 25 %) y eficiencia de la maniobra (0,9 para ASD o tractor empujando, 0,75 para convencional tirando). El resultado es la **suma** de BP, repartida entre los remolcadores.
  - Cantidad de remolcadores: por defecto **según manga y eslora**: 2 (proa y popa); 3 cuando la manga supera 48 m o la eslora supera 300 m, con el tercero empujando de través donde lo pida el práctico. Los dos límites se editan. También se puede fijar a mano de 1 a 4.
  - Reparto: los de proa y popa tiran desde la banda de afuera y alejan el buque del muelle; el de través empuja desde afuera y lo acerca. Cuando trabajan los tres, el de través toma un tercio y proa y popa el resto, según «Parte que toma el de proa». Con los remolcadores en las puntas, ese porcentaje es la posición del centro de presión de viento y corriente (50 % en el medio).
  - Si viento y corriente alejan el buque del muelle y no hay remolcador de través, los de proa y popa no ayudan a acercarlo: el buque se arrima con sus cabos y sus máquinas, y la herramienta lo avisa.
  - B (opcional), frenar el buque desde una velocidad en una distancia dada, por energía cinética, con 10 % de masa agregada.

### Eficiencia Te
El BP certificado se mide a punto fijo con mar calma. Con olas, el remolcador entrega menos. La tabla de Te por BP y Hs trae valores por defecto **aproximados** a GL Noble Denton 0030/ND:
- 80 % en calma.
- Con Hs 2 m: 50 % + BP, hasta 80 %.
- Con Hs 5 m: cae mucho en remolcadores chicos.

Verificalos con la edición vigente de DNV-ST-N001 y editalos si corresponde. Entre valores se interpola.

## Gráficos
- **Gráfico de fuerzas:** cuánto aporta cada componente en cada caso.
- **Polar por ángulo:** BP requerido si todo el ambiente (viento, corriente y olas) llega desde cada dirección. 0° es de proa y 90° de estribor. Sirve para ver el rumbo más desfavorable. En remolque, los círculos verdes son los BP de la flota. El punto naranja se puede arrastrar sobre la curva para leer el BP de cualquier ángulo (o moverlo con las flechas del teclado); con doble clic vuelve al máximo, que queda marcado con un círculo hueco.
- **BP según la velocidad:** en remolque, curvas con calma y con viento y olas de diseño, con la velocidad pedida marcada y las líneas de BP de la flota. En puerto, BP total según el viento, con y sin corriente, y el BP sumado de los mejores remolcadores de la flota.

## Convoy
### Maniobras
- **Tiro de popa con guinche:** remolque de mar, con cable largo, pennant y brida en barcazas y pontones.
- **Tiro de popa con gancho:** río y puerto, con cabo corto. En barcazas y pontones con un solo remolcador va con brida.
- **Tiro de proa:** el remolcador da el cabo desde su proa (típico ASD) y tira dando atrás o girado. Eficiencia 0,9; en convencional 0,5.
- **Abarloado (acoderado):** remolcador al costado, a la banda que elijas. El spring de proa toma el tiro avante, el spring de popa trabaja al dar atrás, y los cabos de proa y popa lo mantienen. Eficiencia 0,85.
- **Empuje:** remolcador empujando, con trincas en remolque y de frente contra el costado en puerto.
- **Remolcador de cola:** atado a la popa del remolcado, para gobierno y frenado. No suma tiro hacia adelante.

### Mover los puntos de firme de los cabos
- **Guinche, gancho, proa y cola:** se arrastra el punto de amarre sobre el borde del casco del remolcado.
- **Abarloado y trincas de empuje (en remolque):** se arrastra cada punta del cabo, en la cubierta del remolcado y en la del remolcador. El punto del remolcador se mueve con él; el del remolcado queda fijo donde lo pusiste. Si dos cabos comparten la bita, al arrastrar se separa uno y el otro queda.
- **Volver atrás:** doble clic en un punto del abarloado o de una trinca lo devuelve a su lugar. «Rehacer propuesta» o cambiar la forma de trabajo borra todos los cambios.
- **Tensión:** en los springs se recalcula con el ángulo real en planta (tiro ÷ coseno). Si el spring queda orientado al revés y no puede tomar el tiro, se marca «Mal orientado» y la configuración no alcanza. Los cabos de proa y popa y las trincas siguen con su tensión estimada, que no depende del ángulo.

### Propuesta automática
- Mar: guinche. Río: gancho.
- Puerto: un remolcador en el **panamá de proa** y otro en el **panamá de popa**, con tiro de proa (ASD o tractor) o con gancho (convencional), abiertos a unos 90° desde la banda de afuera, que es la posición para sostener el buque frente al muelle. En punteado se ve dónde van en la aproximación: en línea, el de proa adelante y el de popa atrás, frenando y gobernando (el frenado se verifica con «Verificar frenado del buque»). Si van 3, el tercero empuja de través en el medio, desde afuera.
- Busca la menor cantidad de remolcadores de la flota que alcanza, con el menor BP total, hasta 4. Si no hay combinación, propone remolcadores genéricos con el BP necesario.

### Aporte de cada remolcador
BP × Te (en remolque) × forma de trabajo × coseno del ángulo de su línea respecto de la dirección en que hay que tirar. Con varios remolcadores tirando del mismo remolcado se aplica un factor por interacción (0,9 por defecto, editable). Es un criterio práctico.

### Líneas
- **Número y color:** cada cabo tiene un número y un color propios, iguales en el dibujo y en la lista. Hay 8 colores; con más de 8 cabos se repiten, pero el número no. En el dibujo, el estado va aparte: borde verde y ✓, cumple; borde rojo y ✕, no cumple; sin borde y con ?, falta cargar el MBL.
- **Lista de cabos:** agrupada por remolcador, con lo que necesita cada uno («Necesita»), el campo para cargar su MBL y su estado. Con Tab o Enter pasás al MBL siguiente. «Necesita» es el mayor de los valores que definen si cumple.
- **Detalle del cabo:** tocá un cabo en la lista o en el dibujo para ver su material, su tensión y una barra por cada criterio, con una marca donde cae tu MBL. Las flechas ‹ › pasan al anterior y al siguiente. En abarloado y empuje, «Copiar material y MBL» los lleva a los otros cabos del mismo remolcador.
- **Tensión:** la parte de la fuerza de cada remolcador dividida por el coseno del ángulo. En la brida se reparte entre las patas según su ángulo. Es la tensión con la fuerza que necesita la maniobra, no con el BP pleno. Abarloado: el spring de proa toma todo el tiro, el de popa se estima en 70 % y los cabos de proa y popa en 25 % del tiro del remolcador en la maniobra. Empuje: cada trinca, 35 %. Remolcador de cola, y remolcadores de puerto que en esa condición no toman fuerza: se usa su BP, porque no hay una fuerza de maniobra calculada. Las estimadas se marcan en el dibujo con línea punteada.

### MBL mínimo de cabos y cable
El MBL requerido usa el mismo criterio para todas las líneas (cable, pennant, bridas, cabos, springs y trincas) y en los tres modos. El detalle de cada cabo muestra todos los valores.
- Verificaciones, cada una con su margen en % (MBL ÷ requerido − 1):
  - **Para la maniobra:** MBL ≥ factor de seguridad de la operación × tensión de la línea. El factor es de cada cálculo («Factor de seguridad de la operación» en el convoy, 2,5 por defecto). Es la que define si la línea alcanza.
  - **Carga de trabajo del cable:** la tensión de diseño no supera MBL ÷ factor propio del cable, el que se carga en Flota (por ejemplo, 1:5). También define si alcanza. Si el cable no tiene el factor cargado, no se verifica y se avisa.
  - **Criterio IMO / DNV (MSC/Circ.884):** 3 × BP hasta 40 t; (3,8 − BP/50) × BP de 40 a 90 t; 2 × BP por encima, con el BP certificado del remolcador. Pennant y brida de acero: igual que el cable; de fibra, 2,3 × con BP menor a 50 t y 1,5 × con BP mayor. Se muestra como referencia y, si no cumple, como aviso: no cambia el resultado de la operación, pero es el criterio que pide un surveyor de garantía en remolque oceánico.
  - **Cabos del abarloado y trincas:** la norma no da fórmula para ellos. Se aplica por analogía la misma relación MBL / BP a su tensión con el remolcador a BP pleno. Es un criterio propio, no normativo, y se marca «por analogía».
- **BP pleno en abarloado y trincas:** además del MBL por la maniobra, el MBL tiene que superar la tensión con el remolcador a BP pleno, para que el cabo no se corte si se usa toda la potencia. También define si alcanza. No lleva factor de seguridad (criterio propio): si se va a trabajar a pleno, tomá como mínimo el MBL IMO / DNV.
- Las defensas del abarloado se siguen calculando con los cabos a BP pleno.

### Cable de remolque de mar: largo, filado y catenaria
- Los datos salen de **Flota** (cable de remolque del remolcador). Si el remolcador no lo tiene cargado, el convoy lo pide: lo cargás ahí mismo y queda guardado en la flota, o seguís con el **cable ideal**: MBL mínimo DNV / IMO, largo `1800 × BP / MBL` redondeado a 10 m y peso sumergido estimado en 0,05 kg/m por t de MBL (acero, aproximado). Lo que cambies en la tabla de líneas vale solo para ese cálculo.
- **Cable a bordo:** se verifica contra el largo mínimo `1800 × BP / MBL` (IMO MSC/Circ.884, reglas DNV para remolcadores). Es lo que tiene que haber en el guinche, no lo que se larga.
- **Largo filado por tramo:** mar / costa y, si lo marcás, río / canal, cada uno con su profundidad mínima. Si dejás el filado vacío, la herramienta toma el más largo que no toca fondo, hasta el cable a bordo. El filado real lo decide el capitán según el tramo y el estado del mar.
- Catenaria de cada tramo con el peso sumergido del cable: la flecha se calcula con la tensión mínima y con la de diseño. Se pide que quede por debajo del 80 % de la profundidad mínima del tramo. En remolque de río hay un solo tramo, con la profundidad cargada en Cálculo.

### Defensas de cubierta (abarloado)
- **Energía de contacto:** ½ × masa reducida × v² × 0,5, con masa agregada lateral 1 + 2T/B en cada casco, × 1,5 por contacto anormal (PIANC WG33, OCIMF STS). Dos cubiertas en contacto tienen que absorberla. Velocidad de contacto por defecto: 0,15 m/s con calma.
- **Compresión:** componentes de los cabos hacia el remolcado, en el peor caso (avante o dando atrás), × (1 + Hs), hasta × 2. Cada cubierta trabaja al 70 % de su reacción.
- **Rendimiento de una cubierta rellena con cabos:** se estima como 0,35 de una defensa cilíndrica de goma del mismo diámetro (ancho ≈ 0,28 × diámetro). Es un criterio práctico y se puede editar.
- **Recomendación:** menor diámetro disponible que cumple energía y compresión, con separación de al menos 2,5 m. Mínimo 3 cubiertas a lo largo del costado de contacto, colgadas a la altura del verduguete o la regala del remolcador, más una en el hombro de proa y otra en la aleta.
- **Roce:** μ × compresión. Sirve como referencia y para dimensionar el amarre de cada defensa (MBL ≥ 3 × el corte). No se cuenta para el tiro: lo toma el spring.
- Cargá el desplazamiento del remolcador en Flota; si falta, se estima por la eslora.

## Ingreso y cuenta

### Ingresar
BP-cal usa la misma cuenta que Previsión meteorológica: el mismo correo, la misma contraseña y el mismo segundo factor (el código de 6 números de la app de autenticación del celular).
- **Si ya usás otra app:** entrá con tus datos de siempre. El acceso a BP-cal te lo da el administrador de tu empresa, o el de la plataforma: estar en otra app no alcanza.
- **Si no la usás:** el titular o el administrador de tu empresa te da de alta en **Herramientas → Usuarios** con una contraseña inicial. Al primer ingreso activás el segundo factor (escaneás el QR con Google Authenticator, Microsoft Authenticator u otra) y elegís tu propia contraseña: 10 caracteres o más, con letras y números.
- **Mantener la sesión en este equipo:** si lo tildás, la sesión sigue abierta al cerrar el navegador. La sesión se cierra sola después de 8 horas sin uso.
- **Seguir sin iniciar sesión:** la app funciona igual, pero todo queda solo en ese navegador.

La sesión de BP-cal es independiente de la de Previsión meteorológica: salir de una no te saca de la otra.

### Roles
- **Titular:** todo, incluidos los usuarios y otros titulares.
- **Administrador:** todo, incluidos los usuarios (menos los titulares).
- **Planificador:** calcula, guarda cálculos y edita la flota.
- **Lectura:** ve la flota, los certificados y los cálculos, abre y saca PDF, pero no guarda ni borra.

### Usuarios de la empresa (Herramientas → Usuarios)
Lo ven el titular y el administrador. Se puede:
- Dar de alta con correo, nombre, rol y contraseña inicial («Generar contraseña»). Pasale los datos por un canal seguro. Un compañero que ya usa otra app en la misma empresa se suma con su cuenta de siempre, sin contraseña inicial. Un correo que ya tiene cuenta en otra empresa solo lo suma el administrador de la plataforma.
- Cambiar el nombre y el rol.
- Elegir qué **módulos** usa cada persona: Remolque en mar, Remolque en río, Maniobra en puerto y Remolcadores (la flota). Solo se pueden repartir los que tiene habilitados la empresa, y eso lo define el administrador de la plataforma. Lo que no está habilitado no aparece en el menú. Los cálculos guardados de ese tipo se ven en la lista, pero no se abren ni se borran. Sin «Remolcadores», la flota se puede usar en los cálculos, pero no se cambia.
- Poner una contraseña inicial nueva y, si perdió el celular, reiniciar el segundo factor. Si la cuenta también se usa en Previsión meteorológica o en otra empresa, eso lo hace el administrador de la plataforma, porque cambia la cuenta en todos lados.
- Dar de baja: le quita solo BP-cal; en las otras apps sigue igual. Si no le queda ninguna app, la cuenta queda bloqueada pero no se borra. La empresa tiene que tener al menos un titular.

### Empresas
Las empresas, su límite de personas y sus módulos habilitados los maneja el administrador de la plataforma en la Consola master. Arriba de la tabla de usuarios también puede elegir de qué empresa ver los usuarios.

### Últimos movimientos (Herramientas)
Debajo de los usuarios, el titular, el administrador y el administrador de la plataforma ven los últimos movimientos de la empresa: altas, bajas y cambios de rol de usuarios, contraseñas iniciales nuevas (y si se reinició el segundo factor), cambios de la empresa y remolcadores o cálculos borrados, con fecha y quién lo hizo.

## Traer buques de Previsión meteorológica
Si tenés usuario en las dos apps, en **Flota → Traer buques de Previsión meteorológica**:
1. Tocá **Ver buques de meteo**. Aparecen los buques de tus empresas en Previsión meteorológica.
2. Tildá los que quieras traer, revisá el tipo (ASD, tractor, convencional u otro) y cargá el **BP certificado** de cada uno: en meteo no figura y sin él no se puede calcular.
3. Tocá **Traer los tildados**. Quedan en la flota de la empresa con el nombre, el tipo y el MMSI en las notas. Después podés completar matrícula, eslora, fechas y el certificado con «Editar».

Los que ya trajiste aparecen como «Ya está en la flota» y no se repiten. Lo pueden hacer el titular, el administrador y el planificador. Los cambios posteriores en meteo no pasan solos a BP-cal.

## Dónde quedan los datos
- **Con la sesión iniciada:** la flota, los certificados, los cálculos y tu tabla Te se guardan en la base de la empresa (Supabase), y los ve todo el equipo de la empresa desde cualquier equipo. Los datos de BP-cal están en una base aparte de los de Previsión meteorológica. La tabla Te es de cada usuario. La pantalla de la última vez queda en el navegador.
- **Sin sesión:** todo se guarda en el navegador de este equipo. Si borrás los datos del navegador, se pierden.
- **Pasar lo del navegador a la empresa:** al ingresar, si en ese navegador hay remolcadores o cálculos guardados sin sesión, la app ofrece subirlos. También se puede hacer después desde **Herramientas → Subir los datos de este navegador**. Lo subido queda además en el navegador, como copia.
- **Respaldo:** **Flota → Descargar respaldo** baja un archivo con la flota, los certificados, los cálculos y la tabla Te, con o sin sesión. **Cargar respaldo** los suma a donde estés trabajando.
