use Taller_Mecanico

select * from ventas;
select * from Detalles_Venta;

exec alta_cabecera_ventas 16, 2, 1, 3, '2022/12/09', 0, null, 0;
exec baja_ventas 16;
exec modificacion_ventas 16, 2, 1, 3, '2022/12/09', 0, null, 0;

exec alta_detalle_ventas 8, 4, 1, 5, 2, 3, 0;
exec baja_detalle_ventas 8;
exec modificacion_detalles_ventas 8, 4, 3, 2;

/*Alta factura*/
create procedure alta_cabecera_ventas 
	@id_venta int,
	@id_cliente int,
	@id_condicion int,
	@id_deposito int,
	@fecha date,
	@monto int,
	@fecha_vencimiento date,
	@saldo_pendiente int
as
begin
	insert into Ventas(id,cliente_id,condicion_id,deposito_id,fecha,monto_total,fecha_vencimiento,saldo_pendiente)
	values(@id_venta,@id_cliente,@id_condicion,@id_deposito,@fecha,@monto,@fecha_vencimiento,@saldo_pendiente);
end

/* Alta detalle ventas */
create procedure alta_detalle_ventas
	@id_detalle int,
	@id_venta int,
	@id_impuesto int,
	@id_repuesto int,
	@id_servicio int,
	@cantidad int,
	@subtotal int
as
begin
	insert into Detalles_Venta(id,venta_id,impuesto_id,repuesto,servicio_id,cantidad,subtotal)
	values(@id_detalle,@id_venta,@id_impuesto,@id_repuesto,@id_servicio,@cantidad,@subtotal);
end

/*Baja factura(primero eliminar Detalles-venta y luego Ventas)*/
create procedure baja_ventas
	@id_venta int
as
begin 
	delete from Ventas where Ventas.id=@id_venta
end

create procedure baja_detalle_ventas
@id_det_venta int
as
begin
	delete from Detalles_Venta where Detalles_Venta.id=@id_det_venta
end

/*Modificar factura*/
create procedure modificacion_ventas
	@id_venta int,
	@id_cliente int,
	@id_condicion int,
	@id_deposito int,
	@fecha date,
	@monto int,
	@fecha_vencimiento date,
	@saldo_pendiente int
as
begin
	update Ventas set cliente_id=@id_cliente,condicion_id=@id_condicion,deposito_id=@id_deposito,fecha=@fecha,
	monto_total=@monto,fecha_vencimiento=@fecha_vencimiento,saldo_pendiente=@saldo_pendiente where id=@id_venta
end

 

create procedure modificacion_detalles_ventas
	@id_detalle int,
	/*@id_venta int,
	@id_impuesto int,*/
	@id_repuesto int,
	@id_servicio int,
	@cantidad int
as
begin
	update Detalles_Venta set repuesto=@id_repuesto,
	servicio_id=@id_servicio,cantidad=@cantidad where id=@id_detalle
end

drop procedure modificacion_detalles_ventas;