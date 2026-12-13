# BP-cal · Bollard pull requerido

Segunda herramienta del paquete de Fernando Etchegaray, después de [Previsión meteorológica](https://github.com/Fetchegaray/prevision-meteo).

Calcula el bollard pull mínimo para:

- **Remolque en mar:** criterio DNV-ST-N001. Sostener el remolque a velocidad cero con el temporal de diseño y llegar a la velocidad de tránsito con calma.
- **Remolque en río:** remontar contra corriente y viento, y sostener posición, con corrección por poca profundidad.
- **Maniobra en puerto:** sostener el buque de través contra viento y corriente, con margen dinámico y reparto entre remolcadores. Opcionalmente, verifica el frenado.

Además:

- **Gráficos:** fuerzas por componente, polar por ángulo y BP según la velocidad (o según el viento en puerto).
- **Convoy:** dibujo a escala en planta con propuesta automática o configuración manual. Cubre abarloado, empuje, tiro de proa, tiro de popa con gancho y con guinche, y de 1 a 8 remolcadores. Los remolcadores y los puntos de amarre se pueden arrastrar.
- **Líneas:** tensión por línea, verificación de MBL (DNV / IMO para remolque de mar), largo mínimo del cable y catenaria contra la profundidad.
- **Flota:** remolcadores con su BP certificado y el certificado adjunto (PDF o imagen), que se puede ver y descargar.
- **Informe PDF** con datos, fuerzas, gráficos y convoy. Los cálculos se guardan y hay respaldo completo en un archivo.

Abrí `index.html` en el navegador o usá la versión publicada con GitHub Pages. Los datos se guardan en el navegador (IndexedDB), sin servidor. El paso a Supabase está preparado: ver `docs/migracion-supabase.md`.

El método de cálculo y sus referencias están en `docs/manual.md` y en la pestaña **Método** de la app.

> Herramienta de estimación para planificar. No reemplaza el cálculo aprobado por la sociedad de clasificación o el surveyor de garantía.
