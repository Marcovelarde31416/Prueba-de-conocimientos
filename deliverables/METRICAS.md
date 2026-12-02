# Propuesta de métricas y KPIs

> **Objetivo:** definir los indicadores que compondrán el reporte semanal de gestión de flota y justificar su utilidad para la toma de decisiones.

---

## 1. Resumen

La métrica principal será la **eficiencia de combustible de la flota**, expresada en litros consumidos por kilómetros recorridos. Este indicador permite monitorear el aprovechamiento del combustible y detectar vehículos con consumos fuera de lo habitual.

Las métricas secundarias complementarán esta visión mediante indicadores de mantenimiento, seguridad, actividad y alertas. En conjunto, permitirán evaluar los costos y los riesgos de la operación.

---

## 2. Jerarquía de métricas

### North star: eficiencia de combustible de la flota

**Nombre:**  
Eficiencia de combustible de la flota (L/km).

**Definición matemática:**

\[
\text{Consumo (L/km)} =
\frac{\text{Litros consumidos}}{\text{Kilómetros recorridos}}
\]

Se calculará semanalmente para el total de la flota y también se desglosará por vehículo y sucursal. Para el total de la flota se debe utilizar la suma de litros dividida entre la suma de kilómetros, no el promedio simple de los consumos individuales de cada viaje.

**Por qué esta y no otra:**

El combustible representa un componente importante del costo operativo de una flota. Esta métrica permite evaluar cuánto combustible se necesita para recorrer una distancia determinada, independientemente de la cantidad de viajes realizados.

Además, durante la exploración se identificaron cuatro vehículos con un consumo aproximadamente dos veces superior al promedio, por lo que este indicador permite dar seguimiento directo a uno de los principales hallazgos.

**Cómo se usa:**

El director de operaciones podrá monitorear la evolución semanal de la eficiencia, comparar vehículos y detectar incrementos anormales en el consumo para solicitar revisiones mecánicas u operativas.

---

### Métricas de soporte

#### Métrica 1. Consumo de combustible por vehículo

**Nombre:**  
Consumo de combustible por vehículo (L/km).

**Definición matemática:**

\[
\text{Consumo por vehículo (L/km)} =
\frac{\text{SUM(litros por vehículo)}}{\text{SUM(km por vehículo)}}
\]

Agrupado por placa y periodo semanal.

**Por qué importa:**

Permite identificar vehículos cuyo consumo se encuentra significativamente por encima del promedio o de la referencia de la flota. Es especialmente importante para dar seguimiento a V-041, V-012, V-027 y V-003.

**Target o benchmark propuesto:**

Utilizar la mediana de consumo de la flota como referencia inicial y establecer una alerta de investigación cuando un vehículo supere en un 50 % dicha referencia.

Este umbral es provisional y deberá ajustarse considerando el modelo del vehículo, su antigüedad, carga y tipo de ruta. La comparación debe realizarse entre vehículos razonablemente similares.

**Cómo se visualiza mejor:**

Gráfico de barras ordenado de mayor a menor consumo, acompañado de una línea de referencia correspondiente a la mediana de la flota.

#### Métrica 2. Costo de mantenimiento por vehículo

**Nombre:**  
Costo total de mantenimiento por vehículo.

**Definición matemática:**

\[
\text{Costo total} = \text{SUM(costo de mantenimiento)}
\]

Agrupado por vehículo, tipo de mantenimiento y periodo semanal o mensual.

Indicador complementario:

\[
\text{Porcentaje correctivo} =
\frac{\text{Costo de mantenimiento correctivo}}
{\text{Costo total de mantenimiento}}
\]

**Por qué importa:**

Permite identificar vehículos que generan gastos extraordinarios y evaluar si existe una concentración de costos en mantenimientos correctivos.

Durante la exploración se identificó un registro de aproximadamente $42,000 correspondiente al vehículo V-022, por lo que este indicador facilitaría su seguimiento.

**Target o benchmark propuesto:**

Mantener los costos dentro de los presupuestos establecidos por la empresa y establecer alertas para registros que superen considerablemente el costo histórico de servicios equivalentes.

**Cómo se visualiza mejor:**

Gráfico de barras por vehículo, segmentado por tipo de mantenimiento (preventivo y correctivo), acompañado de una tabla con los servicios de mayor costo.

#### Métrica 3. Frecuencia de eventos de seguridad por conductor

**Nombre:**  
Eventos de seguridad por conductor y tipo de evento.

**Definición matemática:**

Conteo de eventos:

\[
\text{COUNT(eventos por conductor y tipo)}
\]

Tasa complementaria:

\[
\text{Eventos por viajes} =
\frac{\text{Total de eventos}}{\text{Total de viajes}}
\]

La tasa deberá calcularse por conductor y tipo de evento cuando los datos permitan relacionar cada evento con un viaje.

**Por qué importa:**

Permite identificar conductores que concentran eventos de riesgo y evaluar su comportamiento operativo.

Durante el análisis se identificó que Miguel Hernandez registra seis veces más eventos `panic` que el segundo conductor con mayor cantidad de registros. También se observaron concentraciones de eventos `over_speed` en Rodrigo Ortíz y Miguel Hernandez.

**Target o benchmark propuesto:**

Reducir progresivamente la frecuencia de eventos de seguridad y establecer protocolos de investigación cuando existan concentraciones extraordinarias por conductor.

El objetivo específico deberá definirse de acuerdo con el historial de eventos, la exposición de cada conductor (por ejemplo, viajes realizados) y las políticas de seguridad de la empresa.

**Cómo se visualiza mejor:**

Gráfico de barras agrupadas por conductor y tipo de evento, acompañado de una tabla de detalle para investigar los eventos `panic` y `over_speed`.

#### Métrica 4. Distribución de alertas operativas

**Nombre:**  
Cantidad y tasa de alertas por día de la semana y sucursal.

**Definición matemática:**

Conteo:

\[
\text{COUNT(alertas)}
\]

Tasa complementaria:

\[
\text{Alertas por viajes} =
\frac{\text{Total de alertas}}{\text{Total de viajes}}
\]

Agrupar por día de la semana, sucursal y tipo de alerta.

**Por qué importa:**

Permite detectar patrones temporales y diferencias entre sucursales. Durante la exploración se identificó que los lunes concentran la mayor cantidad de alertas y que la sucursal Centro presenta aproximadamente la mitad de los registros de otras sucursales.

**Target o benchmark propuesto:**

Establecer una tendencia de reducción de alertas por viajes, sin comprometer la detección y el registro adecuado de incidentes.

Las diferencias entre sucursales deberán evaluarse considerando su volumen de actividad y tamaño de flota.

**Cómo se visualiza mejor:**

Mapa de calor con días de la semana en el eje horizontal y sucursales en el eje vertical, complementado con un gráfico de barras por tipo de alerta.

#### Métrica 5. Actividad de la flota

**Nombre:**  
Cantidad de viajes realizados por periodo y vehículo.

**Definición matemática:**

\[
\text{Total de viajes} = \text{COUNT(viajes)}
\]

Agrupado por vehículo, sucursal, día de la semana y periodo.

Indicador complementario:

\[
\text{Promedio diario de viajes} =
\frac{\text{Total de viajes}}{\text{Número de días del periodo}}
\]

**Por qué importa:**

Permite conocer la distribución de la actividad operativa y detectar periodos de mayor demanda. Durante la exploración se encontraron diferencias importantes entre los viajes realizados entre semana y durante los fines de semana.

**Target o benchmark propuesto:**

Establecer niveles de utilización esperados por vehículo y sucursal, de acuerdo con la demanda operativa y la capacidad disponible.

**Cómo se visualiza mejor:**

Gráfico de barras por día de la semana, acompañado de una comparación del promedio diario entre días laborales y fines de semana.

---

## 3. Métricas que consideré y descarté

- **Kilómetros recorridos según años de experiencia del conductor:** se consideró para investigar si la experiencia influía en la distancia recorrida. Sin embargo, las variaciones observadas en el promedio de kilómetros fueron prácticamente nulas, por lo que no se identificó una relación suficientemente relevante para incluirla en el reporte principal.
- **Cantidad de mantenimientos correctivos del vehículo V-049:** inicialmente llamó la atención por registrar tres mantenimientos correctivos. Sin embargo, no se identificó una recurrencia suficientemente significativa que justificara considerarlo un problema prioritario.
- **Eventos `harsh_brake` por conductor:** se analizaron como parte de la evaluación de seguridad, pero no se encontraron concentraciones particularmente alarmantes. Se recomienda mantenerlos dentro del monitoreo general, aunque no requieren prioridad en el reporte inicial.

---

## 4. Qué más necesitaría saber del negocio

- ¿Cuál es el presupuesto semanal o mensual destinado al combustible y mantenimiento de cada sucursal?
- ¿Los eventos `panic`, `over_speed` y las alertas operativas tienen un protocolo de atención definida?
- ¿Existe un consumo de combustible esperado por modelo de vehículo o una referencia histórica para evaluar su eficiencia?
- ¿Cuál es el volumen de viajes esperado por vehículo y sucursal durante una semana normal?
