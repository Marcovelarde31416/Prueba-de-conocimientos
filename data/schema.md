# Esquema del dataset

Los 6 CSVs representan ~1 mes (septiembre 2026) de operacion de una flota
B2B con 50 vehiculos y 40 choferes distribuidos en 4 sucursales.

## vehicles.csv (50 rows)

| Columna | Tipo | Descripcion |
|---------|------|-------------|
| id | int | Identificador unico del vehiculo |
| placa | string | Placa (V-001, V-002, ...) |
| tipo | string | van / truck / pickup |
| anio | int | Ano del vehiculo |
| sucursal | string | Norte / Centro / Sur / Oriente |
| fecha_registro | date | Cuando entro a la flota |

## drivers.csv (40 rows)

| Columna | Tipo | Descripcion |
|---------|------|-------------|
| id | int | Identificador unico del chofer |
| nombre | string | Nombre completo |
| sucursal | string | Base de operaciones |
| licencia_tipo | string | A / B / C |
| fecha_contratacion | date | Cuando se contrato |
| anios_experiencia | int | Anos de experiencia manejando |

## trips.csv (~4,500 rows)

| Columna | Tipo | Descripcion |
|---------|------|-------------|
| id | int | Identificador del viaje |
| vehicle_id | int | FK a vehicles.id |
| driver_id | int | FK a drivers.id |
| started_at | timestamp | Cuando inicio el viaje |
| ended_at | timestamp | Cuando termino |
| distance_km | float | Distancia recorrida en km |
| fuel_consumed_l | float | Combustible consumido en litros |
| status | string | completed / cancelled / aborted |

## events.csv (~1,100 rows)

Eventos crudos reportados por el GPS/sensores de los vehiculos.

| Columna | Tipo | Descripcion |
|---------|------|-------------|
| id | int | Identificador del evento |
| vehicle_id | int | FK a vehicles.id |
| driver_id | int | FK a drivers.id |
| event_type | string | panic / over_speed / geofence_exit / harsh_brake / low_fuel / idle_too_long |
| created_at | timestamp | Cuando ocurrio |
| payload | json | Detalles del evento (varia por tipo) |

## alerts.csv (~500 rows)

Alertas generadas a partir de eventos despues de aplicar reglas de negocio.
Un operador humano las atiende y resuelve.

| Columna | Tipo | Descripcion |
|---------|------|-------------|
| id | int | Identificador de la alerta |
| event_id | int | FK a events.id |
| vehicle_id | int | FK a vehicles.id |
| severity | string | critical / high / medium / low |
| status | string | pending / acknowledged / resolved |
| created_at | timestamp | Cuando se genero la alerta |
| acknowledged_by | string | ID del operador que la atendio |
| acknowledged_at | timestamp | Cuando se atendio |
| resolved_by | string | ID del operador que la resolvio |
| resolved_at | timestamp | Cuando se resolvio |
| resolved_reason | string | Nota del operador al resolver |

## maintenance.csv (100 rows)

Mantenimientos preventivos y correctivos.

| Columna | Tipo | Descripcion |
|---------|------|-------------|
| id | int | Identificador |
| vehicle_id | int | FK a vehicles.id |
| tipo | string | preventive / corrective |
| descripcion | string | Que se hizo |
| costo_mxn | float | Costo en pesos mexicanos |
| fecha_programada | date | Cuando se programo |
| fecha_completada | date | Cuando se completo |
| duracion_horas | float | Horas que tomo el servicio |

---

## Query de ejemplo (verifica tu setup)

```sql
-- Cantidad de viajes por sucursal
SELECT v.sucursal, COUNT(*) AS total_viajes
FROM trips t
JOIN vehicles v ON v.id = t.vehicle_id
WHERE t.status = 'completed'
GROUP BY v.sucursal
ORDER BY total_viajes DESC;
```

Si esto corre en tu herramienta, estas listo.
