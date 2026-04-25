use Taller_Mecanico

/*Vista de stocks de productos*/
alter view Stocks_de_Productos with encryption
as
select Stocks.id as Codigo_Repuesto,Repuestos.nombre as Repuesto,Marcas_Repuestos.nombre as Marca_Repuesto,
Stocks.cantidad as Cantidad,Depositos.nombre as Deposito_local 
from Stocks
join Repuestos on Stocks.repuesto_id=Repuestos.id
join Marcas_Repuestos on Repuestos.marca_repuesto_id=Marcas_Repuestos.id
join Depositos on Stocks.deposito_id=Depositos.id

select * from Stocks_de_Productos;