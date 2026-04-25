use Taller_Mecanico

select * from Ventas;
select * from Detalles_Venta;

select * from Stocks where Stocks.repuesto_id = 1;
select * from Clientes

insert into Ventas values(17, 7, 2, 2, '2022/12/09', 0, '2023/01/09', 0, 0.2)

insert into Detalles_Venta values(9, 17, 1, 1, 2, 5, 0)
update Detalles_Venta set Detalles_Venta.cantidad = 10 where Detalles_Venta.id = 9;
delete from Detalles_Venta where Detalles_Venta.id = 9
rollback

/* Datos de prueba */

exec alta_detalle_ventas 8, 6, 1, 5, 2, 3, 50000;
select * from Ventas;
select * from Detalles_Venta;

exec baja_detalle_ventas 8;
exec modificacion_detalles_ventas 8, 4, 3, 2;

/* Trigger insert Detalles Ventas */
create trigger tr_insert_detalles_venta 
on Detalles_Venta for insert as
begin
	declare @repuesto int, @cantidad int, @subtotal int, @ventaId int, @deposito int, @disponible int;
	select @repuesto = repuesto from inserted;
	select @cantidad = cantidad from inserted;
	select @subtotal = subtotal from inserted;
	select @ventaId = venta_id from inserted;
	select @deposito = deposito_id from Ventas where Ventas.id = @ventaId;
	select @disponible = cantidad from Stocks where Stocks.repuesto_id = @repuesto and Stocks.deposito_id = @deposito;
	
	if(@disponible is null)
	begin
		raiserror ('No hay tal repuesto en el deposito', 16, 1);
		rollback transaction;
	end

	if(@disponible >= @cantidad)
	begin
		update Stocks set cantidad = cantidad - @cantidad where Stocks.repuesto_id = @repuesto and Stocks.deposito_id = @deposito;
		update Ventas set monto_total = monto_total + @subtotal where Ventas.id = @ventaId;
	end
	else
	begin
		raiserror ('Hay menos libros en stock de los solicitados para la venta', 16, 1);
		rollback transaction;
	end
end

drop trigger tr_insert_detalles_venta;

/* Trigger delete Detalles Ventas */
create trigger tr_delete_detalles_venta
on Detalles_Venta for delete as
begin
	declare @repuesto int, @cantidad int, @subtotal int, @ventaId int, @deposito int, @disponible int;
	
	select @repuesto = repuesto from deleted;
	select @cantidad = cantidad from deleted;
	select @subtotal = subtotal from deleted;
	select @ventaId = venta_id from deleted;
	select @deposito = deposito_id from Ventas where Ventas.id = @ventaId;
	select @disponible = cantidad from Stocks where Stocks.repuesto_id = @repuesto and Stocks.deposito_id = @deposito;

	update Stocks set cantidad = cantidad + @cantidad where Stocks.repuesto_id = @repuesto and Stocks.deposito_id = @deposito;
	update Ventas set monto_total = monto_total - @subtotal where Ventas.id = @ventaId;
end

drop trigger tr_delete_detalles_venta;

/* Trigger update Detalles Ventas */
create trigger tr_update_detalles_venta
on Detalles_Venta for update as
begin
	declare @id int,
			@venta_id int,
			@condicion_id int,

			/*Variables para datos actualizados*/
			@cantidad_actualizada int,
			/*Repuesto*/
			@rep_actualizado_id int,
			@precio_rep_actualizado int,
			@imp_rep_actualizado_id int,
			@porc_imp_de_rep_actualizado float,
			/*Servicio*/
			@serv_actualizado_id int,
			@precio_serv_actualizado int,
			@imp_serv_actualizado_id int,
			@porc_imp_de_serv_actualizado float,

			/*Variables para datos viejos*/
			@cantidad_anterior int,
			/*Repuesto*/
			@rep_anterior_id int,
			@precio_rep_anterior int,
			@imp_rep_anterior_id int,
			@porc_imp_de_rep_anterior float,
			/*Servicio*/
			@serv_anterior_id int,
			@precio_serv_anterior int,
			@imp_serv_anterior_id int,
			@porc_imp_de_serv_anterior float;

	select @id = id from inserted;
	select @venta_id from inserted;
	select @condicion_id = condicion_id from Ventas where Ventas.id = @venta_id; 

	/*Datos actualizados*/
	select @cantidad_actualizada = cantidad from inserted;
	/*Repuesto*/
	select @rep_actualizado_id = repuesto from inserted;
	select @precio_rep_actualizado = Repuestos.precio_unitario from Repuestos where Repuestos.id = @rep_actualizado_id;
	select @imp_rep_actualizado_id = Repuestos.impuesto_id from Repuestos join inserted on Repuestos.id = @rep_actualizado_id;
	select @porc_imp_de_rep_actualizado = Impuestos.porcentaje from Impuestos join inserted on Impuestos.id = @imp_rep_actualizado_id; 
	/*Servicio*/
	select @serv_actualizado_id = repuesto from inserted;
	select @precio_serv_actualizado = Servicios.precio_unitario from Servicios where Servicios.id = @serv_actualizado_id;
	select @imp_serv_actualizado_id = Servicios.impuesto_id from Servicios join inserted on Servicios.id = @serv_actualizado_id;
	select @porc_imp_de_serv_actualizado = Impuestos.porcentaje from Impuestos join inserted on Impuestos.id = @imp_serv_actualizado_id;

	/*Datos viejos*/
	select @cantidad_anterior = cantidad from deleted;
	/*Repuesto*/
	select @rep_anterior_id = repuesto from deleted;
	select @precio_rep_anterior = Repuestos.precio_unitario from Repuestos where Repuestos.id = @rep_anterior_id;
	select @imp_rep_anterior_id = Repuestos.impuesto_id from Repuestos join deleted on Repuestos.id = @rep_anterior_id;
	select @porc_imp_de_rep_anterior = Impuestos.porcentaje from Impuestos join deleted on Impuestos.id = @imp_rep_anterior_id;
	/*Servicio*/
	select @serv_anterior_id = repuesto from deleted;
	select @precio_serv_anterior = Servicios.precio_unitario from Servicios where Servicios.id = @serv_anterior_id;
	select @imp_serv_anterior_id = Servicios.impuesto_id from Servicios join deleted on Servicios.id = @serv_anterior_id;
	select @porc_imp_de_serv_anterior = Impuestos.porcentaje from Impuestos join deleted on Impuestos.id = @imp_serv_anterior_id;

	if update(id)
	begin 
		raiserror('No se puede modificar el id de la venta',10, 1);
		rollback transaction;
	end
	else if update(venta_id)
	begin
		raiserror('No se puede modificar la cabecera de factura',10, 1);
		rollback transaction;
	end

	if update(impuesto_id)
	begin 
		raiserror('No se puede modificar el impuesto, es un registro de ese momento de la transacción',10, 1);
		rollback transaction;
	end

	if update(repuesto)
	begin
		update Detalles_Venta set subtotal =  subtotal - cantidad * (@precio_rep_anterior + (@precio_rep_anterior * @porc_imp_de_rep_anterior)) + cantidad * (@precio_rep_actualizado + (@precio_rep_actualizado * @porc_imp_de_rep_actualizado)) where Detalles_Venta.id = @id;
		if(@condicion_id = 1)
		begin
			update Ventas set monto_total = monto_total - @cantidad_actualizada * (@precio_rep_anterior + (@precio_rep_anterior * @porc_imp_de_rep_anterior)) + @cantidad_actualizada * (@precio_rep_actualizado + (@precio_rep_actualizado * @porc_imp_de_rep_actualizado)) where Ventas.id = @venta_id;
		end
		else
		begin
			update Ventas set monto_total = monto_total - @cantidad_actualizada * (@precio_rep_anterior + (@precio_rep_anterior * @porc_imp_de_rep_anterior)) + @cantidad_actualizada * (@precio_rep_actualizado + (@precio_rep_actualizado * @porc_imp_de_rep_actualizado)) where Ventas.id = @venta_id;
			update Ventas set saldo_pendiente = saldo_pendiente - @cantidad_actualizada * (@precio_rep_anterior + (@precio_rep_anterior * @porc_imp_de_rep_anterior)) + @cantidad_actualizada * (@precio_rep_actualizado + (@precio_rep_actualizado * @porc_imp_de_rep_actualizado)) where Ventas.id = @venta_id;
		end
	end

	if update(servicio_id)
	begin
		update Detalles_Venta set subtotal =  subtotal - cantidad * (@precio_serv_anterior + (@precio_serv_anterior * @porc_imp_de_serv_anterior)) + cantidad * (@precio_serv_actualizado + (@precio_serv_actualizado * @porc_imp_de_serv_actualizado)) where Detalles_Venta.id = @id;
		if(@condicion_id = 1)
		begin
			update Ventas set monto_total = monto_total - @cantidad_actualizada * (@precio_serv_anterior + (@precio_serv_anterior * @porc_imp_de_serv_anterior)) + @cantidad_actualizada * (@precio_serv_actualizado + (@precio_serv_actualizado * @porc_imp_de_serv_actualizado)) where Ventas.id = @venta_id;
		end
		else
		begin
			update Ventas set monto_total = monto_total - @cantidad_actualizada * (@precio_serv_anterior + (@precio_serv_anterior * @porc_imp_de_serv_anterior)) + @cantidad_actualizada * (@precio_serv_actualizado + (@precio_serv_actualizado * @porc_imp_de_serv_actualizado)) where Ventas.id = @venta_id;
			update Ventas set saldo_pendiente = saldo_pendiente - @cantidad_actualizada * (@precio_serv_anterior + (@precio_serv_anterior * @porc_imp_de_serv_anterior)) + @cantidad_actualizada * (@precio_serv_actualizado + (@precio_serv_actualizado * @porc_imp_de_serv_actualizado)) where Ventas.id = @venta_id;
		end
	end

	if update(cantidad)
	begin
		update Detalles_Venta set subtotal = @cantidad_actualizada * ((@precio_rep_actualizado + (@precio_rep_actualizado * @porc_imp_de_rep_actualizado)) + (@precio_serv_actualizado + (@precio_serv_actualizado * @porc_imp_de_serv_actualizado))) where Detalles_Venta.id = @id;
		if(@condicion_id = 1)
		begin
			update Ventas set monto_total = monto_total - @cantidad_anterior * ((@precio_rep_actualizado + @precio_rep_actualizado*@porc_imp_de_rep_actualizado) + (@precio_serv_actualizado + @precio_serv_actualizado*@porc_imp_de_serv_actualizado)) + 
								@cantidad_actualizada * ((@precio_rep_actualizado + @precio_rep_actualizado*@porc_imp_de_rep_actualizado) + (@precio_serv_actualizado + @precio_serv_actualizado*@porc_imp_de_serv_actualizado)) where Ventas.id = @venta_id;
		end
		else
		begin
			update Ventas set monto_total = monto_total - @cantidad_anterior * ((@precio_rep_actualizado + @precio_rep_actualizado*@porc_imp_de_rep_actualizado) + (@precio_serv_actualizado + @precio_serv_actualizado*@porc_imp_de_serv_actualizado)) + 
								@cantidad_actualizada * ((@precio_rep_actualizado + @precio_rep_actualizado*@porc_imp_de_rep_actualizado) + (@precio_serv_actualizado + @precio_serv_actualizado*@porc_imp_de_serv_actualizado)) where Ventas.id = @venta_id;
			update Ventas set saldo_pendiente = saldo_pendiente - @cantidad_anterior * ((@precio_rep_actualizado + @precio_rep_actualizado*@porc_imp_de_rep_actualizado) + (@precio_serv_actualizado + @precio_serv_actualizado*@porc_imp_de_serv_actualizado)) + 
								@cantidad_actualizada * ((@precio_rep_actualizado + @precio_rep_actualizado*@porc_imp_de_rep_actualizado) + (@precio_serv_actualizado + @precio_serv_actualizado*@porc_imp_de_serv_actualizado)) where Ventas.id = @venta_id;
		end
	end
end

drop trigger tr_update_detalles_venta;