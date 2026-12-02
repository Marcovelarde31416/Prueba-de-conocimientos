# Submission

> **Nota:** este documento describe el proceso de trabajo y las decisiones tomadas durante el análisis. Los hallazgos y las métricas se desarrollan en los archivos `INSIGHTS.md` y `METRICAS.md`.

---

## 1. Datos del aplicante

**Nombre:**  
Marco Antonio Velarde Garcés

**Tiempo real invertido:**  
Dos sesiones de 2 horas.

**Motor SQL utilizado:**  
PostgreSQL.

**Herramientas de BI y análisis:**  
Python (Pandas) para exploración y análisis inicial de datos; PostgreSQL para consultas SQL y análisis relacional.

**Herramienta utilizada para ejecutar consultas SQL:**  
TablePlus

---

## 2. Cómo abordé el problema

Mi primer paso fue utilizar Python y Pandas para realizar una exploración general de los datos. Revisé los tipos de datos, la estructura de las tablas y la información disponible, con el objetivo de comprender cómo estaba organizado el conjunto de datos y detectar posibles necesidades de limpieza o información faltante.

Posteriormente, trabajé con PostgreSQL, ejecutando consultas para revisar el esquema y conocer el contenido de cada tabla.

Comencé explorando la relación entre la experiencia de los conductores y los kilómetros recorridos, con la intención de identificar posibles diferencias en el comportamiento operativo. Al encontrar variaciones prácticamente nulas, descarté esta línea como un problema prioritario.

Después enfoqué el análisis en tres áreas principales:

1. **Seguridad:** revisé los eventos `over_speed`, `panic` y `harsh_brake` para identificar concentraciones por conductor y posibles comportamientos de riesgo.
2. **Mantenimiento:** analicé los tipos de servicios, sus costos y la frecuencia de mantenimientos correctivos y preventivos para detectar posibles anomalías en los vehículos.
3. **Eficiencia operativa:** estudié los viajes, relacionando kilómetros recorridos y litros de combustible consumidos para identificar vehículos con un consumo superior al promedio.

Una vez identificados los vehículos con mayor consumo, contrasté sus resultados con los registros de mantenimiento y eventos para buscar posibles explicaciones. También investigué los costos extraordinarios de mantenimiento, la distribución de alertas por día y sucursal, y las diferencias de actividad entre días laborales y fines de semana.

Finalmente, organicé los hallazgos considerando su posible impacto económico y operativo, priorizando aquellos que podrían requerir una investigación o intervención por parte del área de operaciones.

---

## 3. Uso de inteligencia artificial

**Herramientas utilizadas:**  
ChatGPT.

**Para qué la utilicé:**  
Utilicé inteligencia artificial como herramienta de apoyo para organizar los hallazgos, estructurar las métricas y KPIs, mejorar la redacción de los documentos y evaluar la interpretación de algunos resultados desde una perspectiva de negocio, de acuerdo a mi propio análisis.

**Dónde edité o rechacé sus sugerencias:**  
La exploración de los datos, la ejecución de las consultas SQL y la identificación inicial de los hallazgos fueron realizadas por mí.
Los análisis de negocio de la IA para hacer los documentos en algunas partes eran incoherentes debido a que tenía falta de información, por ejemplo preguntas como la clasificación de los eventos o sveridad de las alertas, ya que nunca le di acceso a la data.

Utilicé la IA como apoyo para revisar la lógica de las métricas y mejorar la presentación de los resultados. Las recomendaciones y conclusiones se contrastaron con los resultados obtenidos durante el análisis, evitando incluir afirmaciones que no estuvieran respaldadas por los datos.

**Un hallazgo que la IA sugirió y descarté (si aplica):**  
La IA buscaba forzosamente análisis por cada 100 km de viaje o cada 100 viajes, probablemente por los muestreos de información, sin embargo lo descarté porque no todo quedaba dentro de 100 viajes o 100 km.

---

## 4. Si tuviera otras 3 horas, qué haría

Profundizaría en la investigación de los cuatro vehículos con consumo de combustible aproximadamente dos veces superior al promedio de la flota.

Relacionaría sus viajes con las rutas, conductores, horarios, distancias y registros de mantenimiento para identificar posibles patrones que expliquen el consumo elevado. Considero que esta investigación tendría un impacto directo en el control de los costos operativos y permitiría generar recomendaciones más precisas para el área de operaciones.

---

## 5. Preguntas antes de ir a producción

- ¿Existen valores de referencia de consumo de combustible por modelo de vehículo, considerando antigüedad, capacidad de carga y condiciones de operación?
- ¿Podemos acceder a información adicional de rutas, ubicación GPS y facturas de combustible para investigar las anomalías identificadas?
- ¿Qué criterios utiliza actualmente la empresa para clasificar y atender los eventos `panic`, `over_speed` y las alertas operativas?

---

## 6. Video walkthrough

**Enlace:**  

https://drive.google.com/file/d/1aWyJiK8G8UqGVyNbETD_aN7iKJf4RClv/view?usp=sharing
