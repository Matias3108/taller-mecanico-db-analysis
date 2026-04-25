use Taller_Mecanico

/* Ranking de productos (Productos más vendidos, por cantidad de productos). (2) */
select top 2 Repuestos.nombre, sum(Detalles_Venta.repuesto) as Cantidad
from Detalles_venta
inner join Repuestos 
on Detalles_Venta.repuesto = Repuestos.id
group by Repuestos.nombre