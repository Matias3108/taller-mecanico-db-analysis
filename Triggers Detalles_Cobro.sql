use Taller_Mecanico

select * from Ventas
select * from Detalles_Cobro
select * from Cobro_Clientes
select * from Clientes
update Clientes set saldo_pendiente = 1000000 where Clientes.id = 7

insert into Cobro_Clientes values(1, 7, 0, '2022/12/09')
insert into Detalles_Cobro values(1, 16, 1, 500000)
delete from Detalles_Cobro where Detalles_Cobro.id = 1

/*Trigger insert detalle_cobro_clientes*/
create trigger  tr_in_detalle_cobro_clientes
on Detalles_Cobro for insert
as
begin
	declare @venta int , @cobro int , @pendiente int, @monto int 
	
	select @venta=venta_id,@cobro=cobro_id,@monto=subtotal from inserted
	
	select @pendiente=saldo_pendiente from Ventas where id=@venta
	
	if(@pendiente>0)
		if(@monto<=@pendiente)
			update Ventas set saldo_pendiente=saldo_pendiente-@monto where id=@venta
		else
		begin
			raiserror (' El monto a cobrar es menor ', 16, 1);
			rollback transaction;
		end
	else
		begin
			raiserror (' La Factura de Venta no tiene saldos pendientes ', 16, 1);
			rollback transaction;
		end
 end

/*Trigger delete detalle_cobro_clientes*/
create trigger  tr_dl_cobro_clientes
on Cobro_Clientes for delete
as
begin
	declare @cliente int , @cobrado int , @pendiente int, @credito int 

	select @cliente= cliente_id,@cobrado=monto_cobrado from deleted
	select @pendiente=saldo_pendiente,@credito=linea_credito from Clientes where id=@cliente
			update Clientes set saldo_pendiente=saldo_pendiente+@cobrado,linea_credito=linea_credito-@cobrado
end

/*Trigger update detalle_cobro_clientes*/