use Taller_Mecanico

/* Productos que no se vendieron por rango de fecha: producto, descripción, 
precio de compra, ultima fecha de venta. (3) (Resolver con procedimiento 
almacenado) */

create procedure Proc_No_Vendidos
	@FechaInicio date,
	@FechaLimite date
as
begin
	select Repuestos.nombre as Repuestos, Repuestos.precio_unitario as Precio_Unitario
	from Repuestos 
	where Repuestos.id not in (	select Detalles_Venta.repuesto as repuesto_id
				from Ventas 
				inner join Detalles_Venta 
				on Ventas.id = Detalles_Venta.venta_id
				where Ventas.fecha between @FechaInicio and @FechaLimite)
end
go

exec Proc_No_Vendidos '2022-11-11', '2022-11-20';