use Taller_Mecanico

select* from Stocks order by Stocks.repuesto_id, Stocks.deposito_id;

select * from Transferencias_Productos;
select * from Detalles_Tranferencias_Productos where Detalles_Tranferencias_Productos.transferencia_producto_id = 4;
insert into Detalles_Tranferencias_Productos values(5, 4, 1, 50);

select * from Stocks where Stocks.repuesto_id = 1;

update Detalles_Tranferencias_Productos set cantidad = 5 where Detalles_Tranferencias_Productos.id = 5;

delete from Detalles_Tranferencias_Productos where Detalles_Tranferencias_Productos.id = 5;

/*Trigger insert Transferencia*/
create trigger tr_insert_Detalles_Tranferencia 
on Detalles_Tranferencias_Productos for insert as
begin
	declare @transferencia_producto_id int, @cantidad int, 
			@deposito_origen_id int, @deposito_destino_id int, @disponible_deposito_origen int;

	select @transferencia_producto_id = transferencia_producto_id from inserted;
	select @cantidad = cantidad from inserted;
	select @deposito_origen_id = deposito_origen_id, @deposito_destino_id = deposito_destino_id from inserted join Transferencias_Productos 
															on Transferencias_Productos.id = @transferencia_producto_id;
	select @disponible_deposito_origen = cantidad from Stocks where Stocks.deposito_id = @deposito_origen_id;

	if(@disponible_deposito_origen < @cantidad)
	begin
		raiserror ('La cantidad sobrepasa la cantidad de stock', 16, 1);
		rollback transaction;
	end
	update Stocks set cantidad = cantidad - @cantidad where Stocks.deposito_id = @deposito_origen_id;
	update Stocks set cantidad = cantidad + @cantidad where Stocks.deposito_id = @deposito_destino_id;
end

/*Trigger delete Transferencia*/
create trigger tr_delete_Detalles_Tranferencia
on Detalles_Tranferencias_Productos for delete as
begin
	declare @transferencia_producto_id int, @cantidad int, @deposito_origen_id int, @deposito_destino_id int;
	
	select @transferencia_producto_id = transferencia_producto_id from deleted;
	select @cantidad = cantidad from deleted;
	select @deposito_origen_id = deposito_origen_id, @deposito_destino_id = deposito_destino_id from deleted join Transferencias_Productos 
															on Transferencias_Productos.id = @transferencia_producto_id;

	update Stocks set cantidad = cantidad + @cantidad where Stocks.deposito_id = @deposito_origen_id;
	update Stocks set cantidad = cantidad - @cantidad where Stocks.deposito_id = @deposito_destino_id;
end

/*Trigger update Transferencia*/
create trigger tr_update_Detalles_Transferencia
on Detalles_Tranferencias for update as
begin
end