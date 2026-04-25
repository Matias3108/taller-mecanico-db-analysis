use Taller_Mecanico

select * from Ventas;

/*Datos de prueba*/
exec alta_cabecera_ventas 16, 2, 1, 3, '2022/12/09', 0, null, 0;
exec baja_ventas 16;
exec modificacion_ventas 16, 2, 1, 3, '2022/12/09', 0, null, 0;

/* Trigger insert Ventas */
create trigger tr_insert_venta 
on Ventas for insert as 
begin
	declare @id int, @condicionId int, @descuento int, @montoTotal int, @clienteId int, @lineaCreditoDisponible int;

	select @id = id from inserted;
	select @condicionId = condicion_id from inserted;
	select @montoTotal = monto_total from inserted;
	select @descuento = descuento from inserted;
	select @clienteId = cliente_id from inserted;
	select @lineaCreditoDisponible = linea_credito from Clientes where Clientes.id = @clienteId;

	if(@condicionId = 2)
	begin
		if(@lineaCreditoDisponible > 0)
		begin
			update Clientes set linea_credito = linea_credito - (@montoTotal * @descuento), saldo_pendiente = saldo_pendiente + (@montoTotal * @descuento) where Clientes.id = @clienteId;
			update Ventas set monto_total = monto_total - (@montoTotal * descuento) where Ventas.id = @id;
		end
		else
		begin
			raiserror ('La linea de credito ha llegado a su limite', 16, 1);
			rollback transaction;
		end
	end
	else
	begin
		update Ventas set monto_total = monto_total - (@montoTotal * descuento) where Ventas.id = @id; 
	end

end

drop trigger tr_insert_venta ;

/* Trigger delete Ventas */
create trigger tr_delete_venta
on Ventas for delete as 
begin
	declare @id int, @condicionId int, @descuento int, @montoTotal int, @clienteId int, @lineaCreditoDisponible int;

	select @id = id from deleted;
	select @condicionId = condicion_id from inserted;
	select @montoTotal = monto_total from deleted;
	select @clienteId = cliente_id from deleted;

	delete from Detalles_Venta where Detalles_Venta.venta_id = @id;
	if(@condicionId = 2)
	begin	
		update Clientes set linea_credito = linea_credito + (@montoTotal * @descuento), saldo_pendiente = saldo_pendiente - (@montoTotal * @descuento) where Clientes.id = @clienteId;
	end
end

drop trigger tr_delete_venta;

/*Trigger update Ventas*/
create trigger tr_update_venta
on Ventas for update as
begin
	declare @id int, @condicion_actualizado_id int, @cliente_id int, @descuento_actualizado float, @descuento_anterior float;

	select @id = id from inserted;
	select @condicion_actualizado_id = condicion_id from inserted;
	select @cliente_id = cliente_id from inserted;
	select @descuento_actualizado = descuento from inserted;
	select @descuento_anterior = descuento from deleted;

	if update(condicion_id)
	begin
		if(@condicion_actualizado_id = 1)
		begin
			update C set linea_credito = linea_credito + Ventas.monto_total from Clientes C 
					join Ventas on C.id = Ventas.cliente_id where C.id = @cliente_id;
			update C set C.saldo_pendiente = C.saldo_pendiente - Ventas.monto_total from Clientes C 
					join Ventas on C.id = Ventas.cliente_id where C.id = @cliente_id;
			update Ventas set saldo_pendiente = saldo_pendiente - monto_total where Ventas.cliente_id = @cliente_id;
			update Ventas set fecha_vencimiento = fecha where Ventas.cliente_id = @cliente_id;
		end
		else
		begin
			update C set linea_credito = linea_credito - Ventas.monto_total from Clientes C 
					join Ventas on C.id = Ventas.cliente_id where C.id = @cliente_id;
			update C set C.saldo_pendiente = C.saldo_pendiente + Ventas.monto_total from Clientes C 
					join Ventas on C.id = Ventas.cliente_id where C.id = @cliente_id;
			update Ventas set saldo_pendiente = saldo_pendiente + monto_total where Ventas.cliente_id = @cliente_id;
		end
	end

	if update(descuento)
	begin
		update Ventas set monto_total = monto_total - (monto_total * @descuento_actualizado) where Ventas.cliente_id = @cliente_id;
		if(@condicion_actualizado_id = 2)
		begin
			update Ventas set saldo_pendiente = monto_total where Ventas.cliente_id = @cliente_id;
			update C set C.saldo_pendiente = C.saldo_pendiente - (monto_total - (monto_total * @descuento_anterior)) + 
						(monto_total - (monto_total * @descuento_actualizado)) from Clientes C join Ventas 
						on Ventas.cliente_id = C.id where Ventas.cliente_id = @cliente_id;
			update C set linea_credito = linea_credito + (monto_total - (monto_total * @descuento_anterior)) - 
						(monto_total - (monto_total * @descuento_actualizado)) from Clientes C join Ventas 
						on Ventas.cliente_id = C.id where Ventas.cliente_id = @cliente_id;
		end
	end
end

drop trigger tr_update_venta;