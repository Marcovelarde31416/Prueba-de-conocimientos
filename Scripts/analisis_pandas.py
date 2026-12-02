import pandas as pd

# Direcciones
dir_alerts = "C:/Users/marco/OneDrive/Escritorio/Prueba/teórica/proyecto/data/alerts.csv"
dir_drivers = "C:/Users/marco/OneDrive/Escritorio/Prueba/teórica/proyecto/data/drivers.csv"
dir_events = "C:/Users/marco/OneDrive/Escritorio/Prueba/teórica/proyecto/data/events.csv"
dir_maintenance = "C:/Users/marco/OneDrive/Escritorio/Prueba/teórica/proyecto/data/maintenance.csv"
dir_trips = "C:/Users/marco/OneDrive/Escritorio/Prueba/teórica/proyecto/data/trips.csv"
dir_vehicles = "C:/Users/marco/OneDrive/Escritorio/Prueba/teórica/proyecto/data/vehicles.csv"

#* Cargar archivos
vehicles = pd.read_csv(dir_vehicles)
drivers = pd.read_csv(dir_drivers)
trips = pd.read_csv(dir_trips)
events = pd.read_csv(dir_events)
alerts = pd.read_csv(dir_alerts)
maintenance = pd.read_csv(dir_maintenance)

#* Revisar dimensiones
print(trips.shape)
print(vehicles.shape)
print(drivers.shape)
print(trips.shape)
print(events.shape)
print(alerts.shape)
print(maintenance.shape)

#* Revisar estructura
print(vehicles.info())
print(drivers.info())
print(trips.info())
print(events.info())
print(alerts.info())
print(maintenance.info())

#* Revisar primeras filas
print("")
print("Tabla de vehiculos: ")
print(vehicles.head())
print("")
print("Tabla de conductores: ")
print(drivers.head())
print("")
print("Tabla de viajes: ")
print(trips.head())
print("")
print("Tabla de eventos: ")
print(events.head())
print("")
print("Tabla de alertas: ")
print(alerts.head())
print("")
print("Tabla de mantenimieto: ")
print(maintenance.head())

#* Revisar valores nulos
print(vehicles.isnull().sum())
print(drivers.isnull().sum())
print(trips.isnull().sum())
print(events.isnull().sum())
print(alerts.isnull().sum())
print(maintenance.isnull().sum())

# Revisar duplicados
print(vehicles.duplicated().sum())
print(drivers.duplicated().sum())
print(trips.duplicated().sum())
print(events.duplicated().sum())
print(alerts.duplicated().sum())
print(maintenance.duplicated().sum())