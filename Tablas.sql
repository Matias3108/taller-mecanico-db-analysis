create database Taller_Mecanico

use Taller_Mecanico

create table Paises (
	id int not null primary key,
	nombre varchar(100)
)

create table Ciudades (
	id int not null primary key,
	pais_id int not null foreign key references Paises (id),
	nombre varchar(150)
)

create table Depositos (
	id int not null primary key,
	ciudad_id int not null foreign key references Ciudades (id),
	nombre varchar(150)
)

create table Empleados (
	id int not null primary key,
	deposito_id int not null foreign key references Depositos (id),
	nombre varchar(150)
)

create table Lineas_Repuestos(
	id int not null primary key,
	nombre varchar(60)
);

create table Marcas_Repuestos(
	id int not null primary key,
	nombre varchar(60)
);

create table Impuestos(
	id int not null primary key,
	nombre varchar(50),
	porcentaje int not null
);

create table Repuestos(
	id int not null primary key,
	nombre varchar(60),
	precio_unitario int not null,
	linea_repuesto_id int not null foreign key references Lineas_Repuestos(id),
	marca_repuesto_id int not null foreign key references Marcas_Repuestos(id),
	impuesto_id int not null foreign key references  Impuestos(id)
);

create table Stocks (
	id int not null primary key,
	deposito_id int not null foreign key references Depositos (id),
	repuesto_id int not null foreign key references Repuestos (id),
	cantidad int not null
)

create table Transferencias_Productos (
	id int not null primary key,
	deposito_origen_id int not null foreign key references Depositos (id),
	deposito_destino_id int not null foreign key references Depositos (id),
	empleado_id int not null foreign key references Empleados (id),
	empleado_encargado_id int not null foreign key references Empleados (id),
	fecha date
)

create table Detalles_Tranferencias_Productos (
	id int not null primary key,
	transferencia_producto_id int not null foreign key references Transferencias_Productos (id),
	repuesto_id int not null foreign key references Repuestos (id),
	cantidad int not null
)

create table Clientes (
	id int not null primary key,
	ciudad_id int not null foreign key references Ciudades (id),
	nombre varchar(100),
	correo_electronico varchar(150),
	linea_credito int not null,
	saldo_pendiente int not null
)

create table Telefonos (
	id int not null primary key,
	cliente_id int not null foreign key references Clientes (id),
	numero varchar(50),
	tipo varchar(50)
)

create table Servicios(
	id int not null primary key,
	nombre varchar(100),
	impuesto_id int not null foreign key references Impuestos(id),
	descuento int not null,
	precio_unitario int not null
);

create table Condiciones(
	id int not null primary key,
	nombre varchar(50)
);

create table Ventas(
	id int not null primary key,
	cliente_id int not null foreign key references Clientes(id),
	condicion_id int not null foreign key references Condiciones(id),
	deposito_id int not null foreign key references Depositos(id),
	fecha date,
	monto_total int not null,
	fecha_vencimiento date,
	saldo_pendiente int not null
);

ALTER TABLE Ventas ALTER COLUMN monto_total int;
ALTER TABLE Ventas ALTER COLUMN saldo_pendiente int;

alter table Ventas add descuento float; 
alter table Ventas drop column descuento;

select * from Ventas;
drop table Ventas

create table Detalles_Venta(
	id int not null primary key,
	venta_id int not null foreign key references Ventas(id),
	impuesto_id int not null foreign key references Impuestos(id),
	repuesto int not null foreign key references Repuestos(id),
	servicio_id int not null foreign key references Servicios(id),
	cantidad int not null,
	subtotal int not null
);

drop table Detalles_Venta


create table Cobro_Clientes(
	id int not null primary key,
	cliente_id int not null foreign key references Clientes(id),
	monto_cobrado int not null,
	fecha date
);

create table Detalles_Cobro(
	id int not null primary key,
	venta_id int not null foreign key references Ventas(id),
	cobro_id int not null foreign key references Cobro_Clientes(id),
	subtotal int not null
);

drop table Detalles_Cobro

create table Formas_Pago(
	id int not null primary key,
	nombre varchar(50)
);

create table Detalles_Pago(
	id int not null primary key,
	cobro_id int not null foreign key references Cobro_Clientes(id),
	forma_pago_id int not null foreign key references Formas_Pago(id),
	monto int not null 
);







