# Manual de BP-cal

## Para qué sirve
BP-cal estima el **bollard pull (BP) mínimo** que necesita un remolcador, o un grupo de remolcadores, para tres maniobras: remolque en mar, remolque en río y maniobra en puerto. También propone o permite dibujar la configuración del convoy, verifica las líneas y compara contra la flota propia.

Es una herramienta de planificación. No reemplaza el cálculo aprobado por la sociedad de clasificación o el surveyor de garantía.

## Ayudas y referencias
- Al pasar el mouse sobre cualquier dato a cargar (o al tocarlo en el celular) aparece qué es y un ejemplo.
- Debajo de las pestañas está la franja **Normas y referencias**: DNV-ST-N001, IMO MSC/Circ.884, reglas DNV de remolcadores, ITTC-57 y Denny–Mumford, OCIMF y PIANC. Al pasar el mouse sobre cada una se ve qué parte del cálculo sale de ella. Los criterios prácticos que no son de norma están marcados aparte y se pueden editar.

## Pestañas
- **Cálculo:** datos del remolcado, condiciones de diseño y coeficientes. El resultado se actualiza solo. Muestra el BP mínimo, los casos verificados, la tabla de fuerzas, los gráficos y qué remolcadores de la flota alcanzan. Desde acá se guarda el cálculo y se arma el informe PDF.
- **Convoy:** dibujo a escala en planta. Con «Propuesta automática», la herramienta elige maniobra, cantidad de remolcadores y cuáles de la flota usar. Con «Manual» elegís todo vos. Los remolcadores y los puntos de amarre (círculos naranja) se pueden arrastrar; al mover algo, la configuración pasa a manual. «Rehacer propuesta» vuelve a la automática.
- **Flota:** alta, edición y baja de remolcadores, con su BP certificado, fechas y el certificado adjunto (PDF o imagen, hasta 15 MB). Desde la lista se ve o se descarga. También está el respaldo: descargar y cargar un archivo con la flota, los certificados y los cálculos.
- **Guardados:** cálculos guardados, para abrir, sacar el PDF o borrar.
- **Método:** resumen de las fórmulas y criterios.

## Datos del remolcado
- **Tipo:** buque de formas finas, buque de formas llenas, barcaza con proa lanzada o pontón de proa y popa rectas. El tipo carga coeficientes típicos (Cb, factor de forma, Cp, Cd de viento, reflexión de olas), que se pueden cambiar en «Coeficientes y eficiencia».
- **Eslora, manga y calado:** en la flotación. Si solo tenés la eslora total, usala: queda del lado seguro.
- **Desplazamiento (opcional):** si lo cargás, el Cb se calcula solo como Δ / (L × B × T × densidad).
- **Alturas expuestas:** de frente (puntal − calado + carga o superestructura, vista de proa) y de costado (promedio a lo largo de la eslora). Con ellas salen las áreas al viento. Ej.: 4,55 − 1,50 + 8,00 = 11,05 m.
- **Hélices:** si el remolcado tiene hélices, trabadas o girando libres, suman resistencia.

## Cómo calcula
`BP requerido = (Σ resistencias / Te) × (1 + margen)`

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
  - A, sostener el buque de través, con margen dinámico (PIANC: 20 a 25 %) y eficiencia de la maniobra (0,9 para ASD o tractor empujando, 0,75 para convencional tirando). El resultado es la **suma** de BP, repartida entre proa y popa.
  - B (opcional), frenar el buque desde una velocidad en una distancia dada, por energía cinética, con 10 % de masa agregada.

### Eficiencia Te
El BP certificado se mide a punto fijo con mar calma. Con olas, el remolcador entrega menos. La tabla de Te por BP y Hs trae valores por defecto **aproximados** a GL Noble Denton 0030/ND:
- 80 % en calma.
- Con Hs 2 m: 50 % + BP, hasta 80 %.
- Con Hs 5 m: cae mucho en remolcadores chicos.

Verificalos con la edición vigente de DNV-ST-N001 y editalos si corresponde. Entre valores se interpola.

## Gráficos
- **Gráfico de fuerzas:** cuánto aporta cada componente en cada caso.
- **Polar por ángulo:** BP requerido si todo el ambiente (viento, corriente y olas) llega desde cada dirección. 0° es de proa y 90° de estribor. Sirve para ver el rumbo más desfavorable. En remolque, los círculos verdes son los BP de la flota.
- **BP según la velocidad:** en remolque, curvas con calma y con viento y olas de diseño, con la velocidad pedida marcada y las líneas de BP de la flota. En puerto, BP total según el viento, con y sin corriente, y el BP sumado de los mejores remolcadores de la flota.

## Convoy
### Maniobras
- **Tiro de popa con guinche:** remolque de mar, con cable largo, pennant y brida en barcazas y pontones.
- **Tiro de popa con gancho:** río y puerto, con cabo corto. En barcazas y pontones con un solo remolcador va con brida.
- **Tiro de proa:** el remolcador da el cabo desde su proa (típico ASD) y tira dando atrás o girado. Eficiencia 0,9; en convencional 0,5.
- **Abarloado (acoderado):** remolcador al costado, a la banda que elijas. El spring de proa toma el tiro avante, el spring de popa trabaja al dar atrás, y los cabos de proa y popa lo mantienen. Eficiencia 0,85.
- **Empuje:** remolcador empujando, con trincas en remolque y de frente contra el costado en puerto.
- **Remolcador de cola:** atado a la popa del remolcado, para gobierno y frenado. No suma tiro hacia adelante.

### Propuesta automática
- Mar: guinche. Río: gancho.
- Puerto: tiro de proa (ASD o tractor) o con gancho (convencional). Si el ambiente aleja el buque del muelle, se tira desde afuera. Si lo lleva contra el muelle, se empuja desde afuera.
- Busca la menor cantidad de remolcadores de la flota que alcanza, con el menor BP total, hasta 4. Si no hay combinación, propone remolcadores genéricos con el BP necesario.

### Aporte de cada remolcador
BP × Te (en remolque) × forma de trabajo × coseno del ángulo de su línea respecto de la dirección en que hay que tirar. Con varios remolcadores tirando del mismo remolcado se aplica un factor por interacción (0,9 por defecto, editable). Es un criterio práctico.

### Líneas
- **Tensión:** la parte de la fuerza de cada remolcador dividida por el coseno del ángulo. En la brida se reparte entre las patas según su ángulo. Abarloado: cabos de proa y popa estimados en 25 % del BP. Empuje: trincas en 35 % del BP. Las estimadas se marcan en el dibujo con línea punteada.
- **MBL requerido:**
  - Cable de remolque de mar (DNV / IMO MSC/Circ.884): 3 × BP hasta 40 t; (3,8 − BP/50) × BP de 40 a 90 t; 2 × BP por encima.
  - Pennant y brida de acero: igual que el cable. De fibra: 2,3 × MBL del cable con BP menor a 50 t, 1,5 × con BP mayor.
  - Demás líneas: factor de seguridad editable (2,5 por defecto) sobre el BP del remolcador o la tensión estimada.
- **Cable de mar:**
  - Largo mínimo de referencia: `1800 × BP / MBL` (reglas DNV para remolcadores).
  - Catenaria con el peso sumergido del cable: la flecha se calcula con la tensión mínima y con la de diseño. Se pide que quede por debajo del 80 % de la profundidad mínima de la ruta (en río, la del canal).

### Defensas de cubierta (abarloado)
- **Energía de contacto:** ½ × masa reducida × v² × 0,5, con masa agregada lateral 1 + 2T/B en cada casco, × 1,5 por contacto anormal (PIANC WG33, OCIMF STS). Dos cubiertas en contacto tienen que absorberla. Velocidad de contacto por defecto: 0,15 m/s con calma.
- **Compresión:** componentes de los cabos hacia el remolcado, en el peor caso (avante o dando atrás), × (1 + Hs), hasta × 2. Cada cubierta trabaja al 70 % de su reacción.
- **Rendimiento de una cubierta rellena con cabos:** se estima como 0,35 de una defensa cilíndrica de goma del mismo diámetro (ancho ≈ 0,28 × diámetro). Es un criterio práctico y se puede editar.
- **Recomendación:** menor diámetro disponible que cumple energía y compresión, con separación de al menos 2,5 m. Mínimo 3 cubiertas a lo largo del costado de contacto, colgadas a la altura del verduguete o la regala del remolcador, más una en el hombro de proa y otra en la aleta.
- **Roce:** μ × compresión. Sirve como referencia y para dimensionar el amarre de cada defensa (MBL ≥ 3 × el corte). No se cuenta para el tiro: lo toma el spring.
- Cargá el desplazamiento del remolcador en Flota; si falta, se estima por la eslora.

## Dónde quedan los datos
Todo se guarda en el navegador de este equipo: flota, certificados, cálculos y tabla Te. Si borrás los datos del navegador, se pierden. Usá **Flota → Descargar respaldo** para tener una copia o pasar todo a otra PC.
