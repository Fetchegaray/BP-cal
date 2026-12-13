# Registro de cambios · BP-cal

Cada versión indica qué cambió en la **app** y, cuando corresponda, en la **base de datos** (SQL de Supabase) y en el **servidor**.

**Numeración `MAYOR.MENOR.CORRECCIÓN`:**
- **MAYOR:** cambia la forma de trabajar o hay que migrar datos.
- **MENOR:** funciones nuevas.
- **CORRECCIÓN:** arreglos y ajustes chicos.

El commit de cada versión figura al final, en «Commits de cada versión».

---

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
| 1.2.0 | b20e097 |
| 1.1.0 | 5b038a6 |
| 1.0.0 | 89f9c3d |
