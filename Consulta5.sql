use Taller_Mecanico

/*Ranking de Clientes (Clientes que más compran, por importe de facturación).*/
select top 3 Clientes.nombre,sum(Ventas.monto_total) as totales
from Clientes
join Ventas on Clientes.id=Ventas.cliente_id
group by Clientes.nombre