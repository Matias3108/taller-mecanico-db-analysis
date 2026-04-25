use Taller_Mecanico

select * from Repuestos;

/*Datos de prueba*/
exec pr_alta_producto 19, 'Extintor', 150000, 3, 1, 1;
exec pr_baja_producto 19;
exec pr_modificar_producto 19, 200000, 3, 2;

/*Alta producto*/
create procedure pr_alta_producto 
	@id int,
	@nombre varchar(60),
	@precio_unitario int,
	@linea_repuesto_id int,
	@marca_repuesto_id int,
	@impuesto_id int
as
begin
	insert into Repuestos 
	values (@id, @nombre, @precio_unitario, @linea_repuesto_id, @marca_repuesto_id, @impuesto_id);
end
go


/*Baja producto*/
create procedure pr_baja_producto
	@id int
as
	delete from Repuestos where Repuestos.id = @id;
go


/*Modificar producto*/
create procedure pr_modificar_producto 
	@id int,
	@precio_unitario int,
	@marca_repuesto_id int,
	@impuesto_id int
as
begin
	update Repuestos set precio_unitario = @precio_unitario, marca_repuesto_id = @marca_repuesto_id, impuesto_id = @impuesto_id where Repuestos.id = @id;
end
go
