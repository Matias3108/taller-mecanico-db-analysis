use Taller_Mecanico

/*Trigger insert Cobro_clientes*/
create trigger  tr_in_cobro_clientes
on Cobro_Clientes for insert
as
begin
declare @cliente int , @cobrado int , @pendiente int, @credito int 
	select @cliente= cliente_id,@cobrado=monto_cobrado from inserted
	select @pendiente=saldo_pendiente,@credito=linea_credito from Clientes where id=@cliente
	if(@pendiente>0)
		if(@cobrado<=@pendiente)
			update Clientes set saldo_pendiente=saldo_pendiente-@cobrado,linea_credito=linea_credito+@cobrado
		else
		begin
			raiserror (' El monto a cobrar es menor ', 16, 1);
			rollback transaction;
		end
	else
		begin
			raiserror (' El cliente no tiene saldos pendientes ', 16, 1);
			rollback transaction;
		end
end

/*Trigger delete Cobro_clientes*/
create trigger  tr_dl_cobro_clientes
on Cobro_Clientes for delete
as
begin
declare @cliente int , @cobrado int , @pendiente int, @credito int 
	select @cliente= cliente_id,@cobrado=monto_cobrado from deleted
	select @pendiente=saldo_pendiente,@credito=linea_credito from Clientes where id=@cliente
			update Clientes set saldo_pendiente=saldo_pendiente+@cobrado,linea_credito=linea_credito-@cobrado
end

/*Trigger update Cobro_clientes*/
