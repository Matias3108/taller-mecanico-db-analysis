use Taller_Mecanico

/*Vista de facturas de clientes pendientes de pago*/
create view Facturas_Clientes_Pendientes_Pago with encryption
as
select Ventas.id as Codigo_venta,Clientes.nombre as Nombre_Cliente,Ventas.fecha as fecha_emitida, 
Ventas.fecha_vencimiento,Ventas.saldo_pendiente 
from Ventas
join Clientes on Ventas.cliente_id=Clientes.id
where Ventas.saldo_pendiente != 0;

select*from Facturas_Clientes_Pendientes_Pago;