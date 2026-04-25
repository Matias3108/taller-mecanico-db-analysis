use Taller_Mecanico

select * from Transferencias_Productos;
select * from Detalles_Tranferencias_Productos;

/*Datos de prueba*/
exec pr_alta_Transferencias_Productos 5, 3, 5, 1, 2, '2022/12/19';
exec pr_baja_Transferencias_Productos 5;
exec pr_modificar_Transferencias_Productos 5, 1, 2, 3, 2, '2022/12/10';

exec pr_alta_Detalles_Transferencias_Productos 5, 4, 5, 3;
exec pr_baja_Detalle_Transferencias_Productos 5;
exec pr_modicar_Detalle_Transferencia_Productos 5, 1, 5, 6; 

create procedure pr_alta_Transferencias_Productos
	@id int,
	@deposito_O int,
	@deposito_D int,
	@empleado int,
	@encargado int,
	@fecha date
as 
begin
	insert into Transferencias_Productos(id,deposito_origen_id,deposito_destino_id,empleado_id,empleado_encargado_id,fecha)
	values(@id,@deposito_O,@deposito_D,@empleado,@encargado,@fecha)
end

create procedure pr_alta_Detalles_Transferencias_Productos
	@id int,
	@Transferencia_id int,
	@repuesto int,
	@cantidad int
as
begin
	insert into Detalles_Tranferencias_Productos(id,transferencia_producto_id,repuesto_id,cantidad)
	values(@id,@Transferencia_id,@repuesto,@cantidad)
end

create procedure pr_baja_Transferencias_Productos
	@id int
as
begin
	delete from Transferencias_Productos where id=@id
end

create procedure pr_baja_Detalle_Transferencias_Productos
	@id int
as 
begin
	delete from Detalles_Tranferencias_Productos where id=@id
end

create procedure pr_modificar_Transferencias_Productos
	@id int,
	@deposito_O int,
	@deposito_D int,
	@empleado int,
	@encargado int,
	@fecha date
as
begin
	update Transferencias_Productos set deposito_origen_id=@deposito_O,deposito_destino_id=@deposito_D,
	empleado_id=@empleado,empleado_encargado_id=@encargado,@fecha=@fecha
end

drop procedure pr_modificar_Transferencias_Productos;

create procedure pr_modicar_Detalle_Transferencia_Productos
	@id int,
	@Transferencia_id int,
	@repuesto int,
	@cantidad int
as
begin
	update Detalles_Tranferencias_Productos set transferencia_producto_id=@Transferencia_id,repuesto_id=@repuesto,
	cantidad=@cantidad where Detalles_Tranferencias_Productos.id = @id;
end

drop procedure pr_modicar_Detalle_Transferencia_Productos;
drop procedure pr_alta_Detalles_Transferencias_Productos;
drop procedure pr_baja_Detalle_Transferencias_Productos;