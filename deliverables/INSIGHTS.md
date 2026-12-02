# Hallazgos y propuesta de dashboard

> **Objetivo:** presentar al director de operaciones los principales hallazgos del análisis, su posible impacto en el negocio y las acciones recomendadas.

---

## 1. Hallazgos clave

### Hallazgo 1. Vehículos con consumo de combustible significativamente superior al promedio

**Qué encontré**

Al analizar la relación entre los litros de combustible consumidos y los kilómetros recorridos, identifiqué cuatro vehículos "V-041, V-012, V-027 y V-003" cuyo consumo por kilómetro es aproximadamente el doble del promedio observado en la flota.

Posteriormente, contrasté estos resultados con los registros de mantenimiento y eventos para buscar posibles explicaciones. No encontré una recurrencia significativa de mantenimientos correctivos ni una cantidad relevante de eventos de exceso de velocidad que explicara directamente este comportamiento.

**Por qué importa**

Un consumo considerablemente superior al promedio puede representar un gasto operativo innecesario y afectar la rentabilidad. También puede ser un indicador de problemas mecánicos, condiciones de operación, características de las rutas o hábitos de conducción.

**Qué recomiendo**

- Revisar mecánica y operativamente los cuatro vehículos.
- Verificar sus rutas, cargas y condiciones de operación.
- Contrastar los registros de combustible con facturas o mediciones disponibles.
- Dar seguimiento semanal a su consumo por cada 100 kilómetros.

**Qué aún no sé**

No se cuenta con suficiente información para determinar si el consumo elevado se debe a condiciones mecánicas, hábitos de conducción, características de las rutas o inconsistencias en los registros.

### Hallazgo 2. Concentración de eventos `panic` en un conductor

**Qué encontré**

Al analizar los eventos de seguridad y conducción, identifiqué que el conductor Miguel Hernandez registra seis veces más eventos de tipo `panic` que el segundo conductor con mayor cantidad de registros.

También observé que Rodrigo Ortíz y Miguel Hernandez aparecen entre los conductores con mayor cantidad de eventos `over_speed`. En cambio, los eventos `harsh_brake` no presentaron concentraciones particularmente alarmantes.

**Por qué importa**

Una concentración tan elevada de eventos `panic` puede representar una situación de riesgo para los conductores, los vehículos y terceros. Es importante determinar si estos registros corresponden a emergencias reales, situaciones de conducción riesgosa o activaciones accidentales.

**Qué recomiendo**

- Revisar individualmente los eventos `panic` asociados al conductor.
- Contrastar fechas, horarios, ubicaciones y viajes relacionados.
- Revisar los registros de `over_speed` de los conductores con mayor frecuencia.
- Confirmar qué protocolo sigue la empresa ante cada tipo de evento.

**Qué aún no sé**

No se conoce el contexto de cada evento `panic` ni si todos corresponden a situaciones reales de emergencia.

### Hallazgo 3. Costo extraordinario en un mantenimiento del vehículo V-022

**Qué encontré**

Al ordenar los registros de mantenimiento por costo, identifiqué un servicio asociado al vehículo V-022 (ID 22), descrito como cambio de aceite y filtros, con un importe aproximado de **$42,000**.

Este importe representa aproximadamente seis veces el costo del mantenimiento más elevado entre los demás registros comparables, cuyo valor ronda los $7,000.

**Por qué importa**

Un gasto de esta magnitud puede afectar el presupuesto de mantenimiento de la flota. También podría tratarse de un error de captura, una facturación extraordinaria o un servicio que requiere una justificación adicional.

**Qué recomiendo**

- Solicitar la factura y el desglose del servicio.
- Confirmar si el costo corresponde exclusivamente al cambio de aceite y filtros o si incluye otros trabajos.
- Comparar el importe con servicios equivalentes y proveedores habituales.

**Qué aún no sé**

No se conoce el desglose del importe ni si existen circunstancias extraordinarias que justifiquen el costo.

### Hallazgo 4. Mayor concentración de alertas los lunes

**Qué encontré**

Al distribuir las alertas por día de la semana, observé que los lunes presentan la mayor cantidad de registros.

Adicionalmente, identifiqué que la sucursal Centro presenta aproximadamente la mitad de las alertas registradas en las otras sucursales.

**Por qué importa**

La concentración de alertas en determinados días puede ayudar a identificar patrones operativos, problemas de tráfico, condiciones de trabajo o situaciones que requieren mayor supervisión.

**Qué recomiendo**

- Analizar los tipos de alertas que ocurren los lunes.
- Revisar horarios, sucursales y vehículos asociados.
- Comparar las alertas con el número de viajes y el tamaño de la flota de cada sucursal.
- Investigar si el patrón se mantiene durante varias semanas.

**Qué aún no sé**

No se ha determinado si el incremento de los lunes se relaciona con el tráfico, la planificación de rutas, la cantidad de viajes o algún otro factor operativo.

### Hallazgo 5. Diferencias en la actividad de la flota entre semana y fines de semana

**Qué encontré**

Al segmentar los viajes entre días laborales y fines de semana, observé diferencias importantes en la cantidad de viajes registrados, con una mayor cantidad acumulada durante los fines de semana.

**Por qué importa**

Conocer cómo se distribuye la actividad de la flota permite evaluar su utilización, planificar recursos y comprender si la operación está concentrada en determinados periodos.

**Qué recomiendo**

- Comparar el promedio diario de viajes entre días laborales y fines de semana.
- Desglosar los resultados por sucursal y vehículo.
- Contrastar la actividad con la disponibilidad de unidades y la demanda operativa.
- Investigar si existen diferencias en rutas, horarios o asignación de vehículos.

**Qué aún no sé**

No se conocen las razones operativas o comerciales que explican la mayor actividad acumulada durante los fines de semana. Para comparar ambos periodos de forma justa, es necesario considerar que tienen distinta cantidad de días.

---

## 2. Dashboard propuesto

El dashboard semanal debe permitir al director de operaciones identificar rápidamente el estado de la flota, comparar su desempeño y localizar las áreas que requieren atención.

### Sección 1. Resumen general de la operación

**Objetivo:** mostrar el estado general de la flota durante la semana.

**Visualizaciones propuestas**

- **Tarjetas KPI:** total de viajes, kilómetros recorridos, litros consumidos y consumo promedio por km.
- **Gráfico de líneas:** evolución semanal del consumo de combustible.
- **Gráfico de barras:** viajes realizados por sucursal.

**Justificación:** permite conocer el nivel de actividad y detectar cambios relevantes en el desempeño general de la operación.

### Sección 2. Eficiencia y mantenimiento de la flota

**Objetivo:** identificar vehículos con comportamientos o costos fuera de lo habitual.

**Visualizaciones propuestas**

- **Gráfico de barras ordenado:** consumo de combustible por km, por vehículo.
- **Tabla de vehículos con mayor consumo:** placa, kilómetros recorridos, litros consumidos y consumo por km.
- **Gráfico de barras:** costos de mantenimiento por vehículo, diferenciando mantenimiento preventivo y correctivo.
- **Tabla de servicios extraordinarios:** vehículo, tipo de mantenimiento, fecha y costo.

**Justificación:** facilita la identificación de vehículos que podrían generar gastos extraordinarios y permite priorizar las revisiones mecánicas.

### Sección 3. Seguridad y comportamiento operativo

**Objetivo:** identificar patrones de riesgo y oportunidades de mejora en la conducción.

**Visualizaciones propuestas**

- **Gráfico de barras agrupadas:** eventos `over_speed`, `panic` y `harsh_brake` por conductor.
- **Gráfico de barras:** alertas por día de la semana.
- **Mapa de calor:** alertas por día y sucursal.
- **Tabla de detalle:** conductores y vehículos con mayor concentración de eventos.

**Justificación:** permite identificar conductores, vehículos y periodos que requieren supervisión, capacitación o investigación adicional.

---

## 3. Resumen ejecutivo

El análisis identificó oportunidades de mejora en la eficiencia de combustible, la seguridad de los conductores y el control de los gastos de mantenimiento. Destacan cuatro vehículos con un consumo aproximadamente dos veces superior al promedio, una concentración extraordinaria de eventos `panic` en un conductor y un mantenimiento de aproximadamente $42,000 asociado al vehículo V-022.

Se recomienda priorizar la revisión de estos casos, validar los registros y establecer un seguimiento semanal mediante indicadores de eficiencia, mantenimiento y seguridad para reducir riesgos y controlar los costos operativos.
