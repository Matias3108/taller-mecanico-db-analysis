# 🛠️ Sistema de Datos: Taller Mecánico

Este repositorio contiene la arquitectura de datos y scripts de análisis para un entorno operativo de servicios mecánicos. El enfoque principal es la **integración de datos** y la **analítica descriptiva**.

## 📊 Valor del Proyecto
El proyecto resuelve la necesidad de centralizar la operación de un taller, permitiendo transformar datos transaccionales en información estratégica para el negocio.

## 🚀 Componentes Técnicos
- **Modelado Relacional:** Diseño de tablas normalizadas para Clientes, Ventas, Empleados e Inventario.
- **Automatización (T-SQL):** - `Triggers`: Control automatizado de stock y saldos.
  - `Stored Procedures`: Estandarización de procesos de facturación y carga de productos.
- **Inteligencia de Negocio:**
  - `Vistas`: Reportes listos para consumo en Power BI sobre estados de pago y existencias en almacén.

## 📁 Estructura del Repositorio
- `/Scripts-Estructura`: Creación de la base de datos y tablas.
- `/Scripts-Datos`: Inserción de datos maestros y transaccionales.
- `/Scripts-Logica`: Procedimientos, funciones y disparadores (triggers).
