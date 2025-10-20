# BHD 

Proyecto de ejemplo desarrollado en **.NET 8**, que implementa un sistema bancario básico con arquitectura en **3 capas**:  
**API**, **Core**, e **Infrastructure**.  
Incluye endpoints para gestionar cuentas, transferencias y consultas de transacciones.


---

##  Requisitos previos

Antes de ejecutar el proyecto, asegúrate de tener instalado:

- Visual Studio 2022 & [.NET 8 SDK](https://dotnet.microsoft.com/download)
- [Microsoft SQL Server 2022](https://www.microsoft.com/es-es/sql-server/sql-server-downloads)
- [SQL Server Management Studio (SSMS)](https://aka.ms/ssmsfullsetup)

---

# Configuración de la Base de Datos

1. Crea una base de datos llamada **BHD** en tu SQL Server. **(el scrip esta en el repositorio)** Script_and_data.sql
2. Actualiza la cadena de conexión en el archivo:
3. Ejemplo:
```json
"ConnectionStrings": {
  "DefaultConnection": "Server=localhost;Database=BHD;User Id=sa;Password=TuPassword123;TrustServerCertificate=True;"
}
```
---

#  Cómo ejecutar el proyecto

- Abre la solución BHD.sln en Visual Studio y ejecutar en f5 para la API y los siguientes ENDPOINT:
  
**1- Obtener todas las cuentas : GET /api/accounts.**

 Retorna la lista de cuentas con información del cliente y balance actual.

**2- Realizar transferencia : POST /api/transactions/transfer.**

 Actualiza el balance de ambas cuentas y genera DOS registro en la tabla [Transactions] una de DEBITO Y otra de CREIDITO.

**3- Consultar transacciones de una cuenta : GET /api/transactions/{accountNumber}.**

 Retorna todas las transacciones asociadas a un número de cuenta
