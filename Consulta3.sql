use Taller_Mecanico

/* Informe de facturas de venta vencidas aun no pagadas, desplegar los atributos: 
Factura, fecha, código y nombre del cliente, importe total de la factura y saldo de la 
factura. (2)*/
insert into Clientes(
	id,
	ciudad_id,
	nombre,
	correo_electronico,
	linea_credito,
	saldo_pendiente
)values
(6,2,'Roberto Gonzalez','roberto.gonzalez@gmail.com',1000000,0),
(7,1,'Marcos Fernandez','marc.fernandez@gmail.com',500000,0),
(8,1,'Liz Baez','liz.baez@gmail.com',1000000,0);

select * from Clientes
insert into Ventas(
	id,
	cliente_id,
	condicion_id,
	deposito_id,
	fecha,
	monto_total,
	fecha_vencimiento,
	saldo_pendiente

)values
(7,2,2,2,'2022-06-01',1500000,'2022-08-01',1500000),
(8,4,2,1,'2022-06-25',2500000,'2022-09-01',200000),
(9,4,2,1,'2022-07-01',1000000,'2022-09-01',1000000),
(10,3,1,1,'2022-11-11',500000,'2022-11-11',0),
(11,3,1,1,'2022-11-11',1000000,'2022-11-11',0),
(12,4,1,1,'2022-11-14',2000000,'2022-11-14',0),
(13,4,1,1,'2022-11-14',3000000,'2022-11-14',0);

select * from Ventas

select Ventas.id, Ventas.fecha, Clientes.id,Clientes.nombre,Ventas.monto_total,Ventas.saldo_pendiente
from Ventas
join Clientes on Clientes.id=Ventas.cliente_id
where Ventas.saldo_pendiente!=0 and (DATEDIFF(DAY,Ventas.fecha_vencimiento,GETDATE())>0);