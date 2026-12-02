-- QUERIES.sql
-- Calcula tus top 3 KPIs sobre el dataset provisto.
-- Motor SQL: PostgreSQL

-- =============================================
-- KPI 1: Eficiencia de combustible por vehículo (L/km)
-- =============================================
-- Descripcion:
-- Calcula el consumo de combustible por kilometro recorrido
-- para cada vehiculo, considerando unicamente viajes completados.
-- Permite identificar vehiculos con un consumo elevado y comparar
-- su eficiencia dentro de la flota.

-- Query:
SELECT
	v.placa,
	ROUND((SUM(t.fuel_consumed_l) / NULLIF(SUM(t.distance_km), 0))::numeric, 3) AS consumo_l_km,
	ROUND(SUM(t.fuel_consumed_l)::numeric, 2) AS combustible_total_l,
    ROUND(SUM(t.distance_km)::numeric, 2) AS distancia_total_km,
    COUNT(t.id) AS total_viajes
FROM
	trips t
JOIN
	vehicles v ON v.id = t.vehicle_id
WHERE 
	t.status = 'completed'
GROUP BY
	v.placa
ORDER BY
	consumo_l_km DESC;
	


-- =============================================
-- KPI 2: Costo total de mantenimiento por vehículo
-- =============================================
-- Descripcion:
-- Calcula el gasto acumulado en mantenimiento para cada vehiculo,
-- junto con la cantidad de servicios registrados.
-- Permite identificar vehiculos con costos extraordinarios
-- y concentraciones de gastos de mantenimiento.

-- Query:
SELECT
	v.placa,
	ROUND(SUM(m.costo_mxn)::numeric, 2) AS costo_total,
	COUNT(*) AS cantidades
FROM
	maintenance m
JOIN
	vehicles v ON v.id = m.vehicle_id
GROUP BY
	v.placa
ORDER BY
	costo_total DESC;


-- =============================================
-- KPI 3: Eventos PANIC por conductor
-- =============================================
-- Descripcion:
-- Cuenta los eventos de tipo PANIC registrados por conductor.
-- Permite identificar concentraciones de eventos que podrían
-- requerir una revisión de seguridad y seguimiento operativo.

-- Query:
SELECT
    d.nombre,
    COUNT(*) AS panic_driver
FROM
    events e
JOIN
    drivers d ON d.id = e.driver_id
WHERE
    e.event_type = 'panic'
GROUP BY
    d.nombre
ORDER BY
    panic_driver DESC;

