use Taller_Mecanico

/* Monto de importe total de ventas realizadas en un rango de fecha (entre dos fechas),
desplegar los atributos: fecha, código y nombre del depósito, importe total de ventas
para esa fecha y depósito. (1) */
select Ventas.fecha as Fecha, Depositos.nombre as Deposito, sum(Ventas.monto_total) as TotalVenta
from Ventas
inner join Depositos
on Ventas.deposito_id = Depositos.id
where Ventas.fecha between '2022-11-01' and '2022-11-29'
group by Depositos.nombre, Ventas.fecha 