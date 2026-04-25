use Taller_Mecanico

select * from Clientes;

/*Datos de prueba*/
exec pr_alta_cliente 9, 3, 'Francisco', 'francisco@gmail.com', 500000, 100000;
exec pr_baja_cliente 9;
exec pr_modificar_cliente 9, 'Francisca', 'francisca@gmail.com';


/* Para dar alta/baja/modificación de una tabla simple (clientes, productos, etc) */
/*Alta cliente*/
create procedure pr_alta_cliente
	@id int,
	@ciudad_id	int,
	@nom varchar(100),
	@correo varchar(150),
	@credito int,
	@saldo int
as
begin
	insert into Clientes(id,ciudad_id,nombre,correo_electronico,linea_credito,saldo_pendiente)
	values(@id,@ciudad_id,@nom,@correo,@credito,@saldo)
end

exec pr_alta_cliente 14, 3, 'Benito', 'benito@gmail.com', 500000, 100000;

select * from Clientes;

/*Baja cliente*/
create procedure pr_baja_cliente
	@id int
as 
	delete from Clientes where Clientes.id=@id;
go

/*Modificar cliente*/
create procedure pr_modificar_cliente
	@id int,
	@nom varchar(100),
	@correo varchar(150)
as
	update Clientes set nombre=@nom, correo_electronico=@correo where Clientes.id=@id
go