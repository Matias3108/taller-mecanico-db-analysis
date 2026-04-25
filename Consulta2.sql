use Taller_Mecanico

/* Productos vendidos a clientes, el criterio de recuperación es por rango de clientes y
rango de fechas, desplegar los siguientes atributos: código y nombre del Cliente,
código y descripción del producto, última fecha de venta, último precio unitario de
venta. (1) */
select Clientes.nombre as Cliente, Repuestos.nombre as Producto, Ventas.fecha as Fecha, Repuestos.precio_unitario as Precio_Unitario  
from Ventas
inner join  Detalles_Venta
on Ventas.id = Detalles_Venta.venta_id
inner join Clientes 
on Clientes.id = Ventas.cliente_id 
inner join Repuestos
on Repuestos.id = Detalles_Venta.repuesto
where (Clientes.id between 1 and 5) and (Ventas.fecha between '2022-11-01' and '2022-11-29')