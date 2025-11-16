drop database if exists OfficeDepot;
create database OfficeDepot;
use OfficeDepot;

create table Empleado(IdEmp int auto_increment primary key, 
					  Correo_Emp varchar(50) not null,
                      Nombre_Emp varchar(50) not null,
                      Puesto_Emp varchar(25) not null,
                      Salario_Emp decimal(10,2) not null,
                      Horario_Emp varchar(30) default '10:00Am-5:00Pm' not null,
                      NumEmp_Emp int not null,
                      NumTelefonico_Emp varchar(15) not null,
                      TelContacto_Emp varchar(15) not null,
                      Edad_Emp int default 20 not null,
                      TurnoCodigo_Emp varchar(5) not null,
                      VacPend int default 20 not null
);
insert into Empleado (Correo_Emp,Nombre_Emp,Puesto_Emp,Salario_Emp,Horario_Emp,
                      NumEmp_Emp,NumTelefonico_Emp,TelContacto_Emp,Edad_Emp,TurnoCodigo_Emp,VacPend) values
('Alejandro@gmail.com','Alejandro_Jimenez','Repartidor',1550.6,'10:00Am-3:00Pm',11,'5517131211','5560171312',default,'Mat',default),
('Daniela@gmail.com','Daniela_Gonzales','Cajera',1250.4,default,1,'5560140122','5517182118',18,'Mix',30),
('PepeAlegre@yahoo.com','Pepe_Alegria','Supervisor',55000.7,default,10,'53096008','5517151211',40,'Mix',555),
('JimenaLaLoca@yahoo.com','Jimena_Lopez','Seguridad',156200.8,'7:00Am-3:00Pm',25,'5517161701','5544201405',25,'Mat',250),
('KevinLe@gmail.com','Kevin_Lee','Repartidor',60713.15,'8:00Am-7:00Pm',2,'5513121504','5541017120',30,'Mix',300),
('KarenLu@yahoo.com','Kevin_Lusero','Cajera',15000.5,default,33,'5501121502','5560667170',35,'Mix',350),
('JesusJo@gmail.com','Jesus_Jose','Seguridad',142000.70,default,45,'5501171311','5520117141',50,'Mix',450),
('Jenni@gmail.com','Jennifer_Fernandez','Cajera',1450.50,'11:00Am-4:00Pm',55,'5501671004','5501713110',default,'Mat',100),
('Kris@gmail.com','Krinten_Cedillo','Pasante',0.00,'10:00Am-2:00Pm',5,'5517132202','5501714603',17,'Mat',0),
('Cesa@yahoo.com','Cesar_Ortiz','Conserje',900.50,default,200,'5517131211','5517111200',27,'Mix',240),
('Cesi@yahoo.com','Cesilia_Gutierritos','Seguridad',7000.80,default,500,'5517131120','5517131108',37,'Mix',365),
('Anton@gmail.com','Antony_Antermix','Cajero',300.60,default,450,'5517131120','5560110213',19,'Mix',650),
('Javier@gmail.com','Javier_Xevier','Seguridad',36500.70,default,70,'5570111213','5565120011',65,'Mix',300),
('Alex@gmail.com','Alexandra_Juarez','Cajera',3000.80,default,75,'5517131560','5517131211',26,'Mix',365),
('Alexei@gmail.com','Alexei_Andreovitch','Seguridad',555000.70,default,85,'556008715','5571610151',45,'Mix',550),
('An@yahoo.com','Antonio_Gutierres','Cajero',5000.60,'9:00Am-12:00Pm',95,'557087105','5577215606',38,'Mat',650),
('Al@yahoo.com','Alfonso_Jimenez','Cajero',7500.95,'8:00Am-1:00Pm',100,'5571171300','5517131205',50,'Mat',850),
('Ald@yahoo.com','Aldair_Juarez','Supervisor',850000.75,'8:00Am-2:00Pm',150,'5576514102','5517180952',38,'Mat',950),
('Kal@yahoo.com','Clark_Kent','Seguridad',17000.78,'8:00Am-2:00Pm',250,'5571171311','5544120130',35,'Mat',655),
('Ei@gmail.com','Eiji_Hino','Cajero',4000.70,'9:00Am-2:00Pm',350,'5547021311','5514121100',25,'Mat',65);
describe Empleado;
select * from Empleado order by VacPend desc,Salario_Emp asc;
select * from Empleado order by PuntFide asc, Salario_Emp desc;
select * from Empleado where  TurnoCodigo_Emp = 'Mat';
select * from Empleado where  TurnoCodigo_Emp = 'Mix';
select * from Empleado where  Edad_Emp < 40;
select * from Empleado where  Edad_Emp >= 40;
select max(VacPend),min(Salario_Emp) from Empleado;
select min(VacPend),max(Salario_Emp) from Empleado;
select avg(VacPend),avg(Salario_Emp) from Empleado;
select * from Empleado where Puesto_Emp = 'Cajero';
select * from Empleado where Puesto_Emp = 'Cajera';
select * from Empleado where Puesto_Emp = 'Seguridad';
select * from Empleado where Puesto_Emp = 'Supervisor';
select * from Empleado where Correo_Emp like '%gmail.com';
select * from Empleado where Correo_Emp like '%yahoo.com';
select Puesto_Emp, count(*) FROM Empleado group by Puesto_Emp;
update Empleado set Salario_Emp = Salario_Emp + 100 where IdEmp <=10;
delete from Empleado where IdEmp > 15;
alter table Empleado add column NSS varchar(20);
alter table Empleado drop column NSS;

create table Cliente (IDCL int auto_increment primary key,
					  Nombre varchar(30) not null,
                      CorreoCL varchar(30) not null,
                      TipPago varchar(20) not null,
                      TelContac varchar(15) not null,
                      NumTele varchar(15) not null,
                      PedidOnline varchar(2),
                      PuntFide decimal(10,2),
                      CodPost varchar(10) not null
);
insert into Cliente (Nombre,CorreoCL,TipPago,TelContac,NumTele,PedidOnline,PuntFide,CodPost) values
('Bruno Ramírez','BrunamiRez@gmail.com','Efectivo','5567890123','5512345678','No',5120.50,'01010'),
('Valeria Cruz','Valerruz@yahoo.com','Transferencia','5563344556','5511122233','Si',1200.75,'02020'),
('Emiliano Torres','EmiAnoHororres@gmail.com','Tarjeta','5574455667','5522233344','Si',3400.00,'03030'),
('Camila López','CamiLaPez@yahoo.com','Tarjeta','5585566778','5533344455','No',1505.25,'04040'),
('Nicolás Fernández','Nicolandez@gmail.com','Efectivo','5596677889','5544455566','Si',500.30,'05050'),
('Mariana Pérez','Marerez@yahoo.com','Efectivo','5517788990','5555566677','No',7590.80,'06060'),
('Mateo Sánchez','Manchez@gmail.com','Transferencia','5528899001','5566677788','No',2200.40,'07070'),
('Sofía Ramírez','Sofamirez@yahoo.com','Transferencia','5539900112','5577788899','Si',3100.00,'08080'),
('Rodrigo Molina','RodriMoolina@gmail.com','Efectivo','5541011223','5588899000','Si',4500.25,'09090'),
('Isabella Flores','Isaflores@yahoo.com','Efectivo','5552122334','5599900111','Si',1580.50,'10101'),
('Diego Castillo','Dicastillo@gmail.com','Efectivo','5563233456','5511012345','Si',2500.00,'11111'),
('Fernanda García','Ferdaarcia@yahoo.com','Transferencia','5574344567','5522123456','No',330.75,'12121'),
('Samuel Rojas','Samojas@gmail.com','Transferencia','5585455678','5533234567','Si',410.90,'13131'),
('Alejandra Morales','Alejandral@yahoo.com','Tarjeta','5596566789','5544345678','No',90.00,'14141'),
('Leonardo Navarro','Leovarro@gmail.com','Tarjeta','5517677890','5555456789','No',600.90,'15151'),
('Daniela Vega','Daniega@yahoo.com','Tarjeta','5528788901','5566567890','No',120.75,'16161'),
('Martín Herrera','Martiera@gmail.com','Efectivo','5539899012','5577678901','Si',505.05,'17171'),
('Natalia Ortega','Natega@yahoo.com','Efectivo','5540900123','5588789012','Si',6250.50,'18181'),
('Tomás Delgado','TomAdo@gmail.com','Efectivo','5551011234','5599890123','No',32360.25,'19191'),
('Renata Herrera','Rerrera@yahoo.com','Tarjeta','5561112345','5510101234','No',4520.00,'20202');
describe Cliente;
select * from Cliente;
select * from Cliente order by PuntFide desc, TipPago = 'Transferencia' desc;
select * from Cliente  order by PuntFide asc, TipPago = 'Efectivo' desc;
select * from Cliente where PuntFide < 2200.40;
select * from Cliente where PuntFide >= 2200.40;
select max(PuntFide),min(PuntFide) from Cliente;
select avg(PuntFide) from Cliente;
select * from Cliente where TipPago = 'Efectivo';
select * from Cliente where TipPago = 'Transferencia';
select * from Cliente where TipPago = 'Tarjeta';
select * from Cliente where PedidOnline = 'Si';
select * from Cliente where PedidOnline = 'No';
select * from Cliente where CorreoCL like '%gmail.com';
select * from Cliente where CorreoCL like '%yahoo.com';
select TipPago, count(*) from Cliente group by TipPago;
update Cliente set PuntFide = PuntFide + 300 where IDCL = 1;
delete from Cliente where IDCL > 15;
alter table Cliente add column Sexo varchar(10);
alter table Cliente drop column Sexo;



create table Tienda (IdT int auto_increment primary key,
					 Estado varchar(30) not null,
                     Ciudad varchar(30) not null,
                     Instalaciones varchar(30) not null,
                     CapaciInv int not null,
                     EstaOpe int not null,
                     CodPostal varchar(10) not null,
                     Horario varchar(20) not null,
                     NumTel varchar(15) not null
);
insert into Tienda (Estado,Ciudad,Instalaciones,CapaciInv,EstaOpe,CodPostal,Horario,NumTel) values
('CDMX','CiudadDeMéxico','SucursalCentro',2000,1,'16410','9:00Am-6:30Pm','5520012345'),
('Jalisco','Guadalajara','SucursalNorte',15600,0,'32200','10:00Am-7:00Pm','5531123456'),
('Nuevo León','Monterrey','SucursalSur',1800,1,'13345','8:00Am-5:00Pm','5542234567'),
('Puebla','Puebla','SucursalEste',12000,1,'14450','9:30Am-6:30Pm','5553345678'),
('Yucatán','Mérida','SucursalOeste',100,0,'25500','10:00Am-7:00Pm','5564456789'),
('Querétaro','Querétaro','SucursalCentral',1650,1,'61060','8:30Am-5:30Pm','5575567890'),
('Guanajuato','León','SucursalNorte',14000,1,'79817','9:00Am-6:30Pm','5586678901'),
('Baja California','Tijuana','SucursalSur',139000,0,'08088','10:00Am-7:00Pm','5597789012'),
('Chihuahua','Chihuahua','SucursalEste',11000,1,'19496','8:00Am-5:00Pm','5518890123'),
('Veracruz','Veracruz','SucursalOeste',15000,1,'11590','9:00Am-6:30Pm','5529901234'),
('Hidalgo','Pachuca','SucursalCentro',12000,0,'16054','10:00Am-7:00Pm','5531012345'),
('Michoacán','Morelia','SucursalNorte',13000,1,'21720','8:30Am-6:30Pm','5542123456'),
('Sinaloa','Culiacán','SucursalSur',14000,1,'43930','9:00Am-6:30Pm','5553234567'),
('Sonora','Hermosillo','SucursalEste',41100,0,'14400','10:00Am-7:00Pm','5564345678'),
('Tabasco','Villahermosa','SucursalOeste',21200,1,'15510','8:00Am-5:00Pm','5575456789'),
('Tamaulipas','CiudadVictoria','SucursalCentral',33900,1,'16610','9:00Am-6:30Pm','5586567890'),
('San Luis Potosí','SanLuis','SucursalNorte',3500,0,'17700','10:00Am-7:00Pm','5597678901'),
('Coahuila','Saltillo','SucursalSur',1250,1,'19280','8:30Am-6:30Pm','5518789012'),
('Zacatecas','Zacatecas','SucursalEste',3400,1,'81990','9:00Am-6:30Pm','5529890123'),
('Chiapas','Tuxtla','SucursalOeste',1300,0,'24680','10:00Am-7:00Pm','5530901234');
describe Tienda;
select * from Tienda;
select * from Tienda order by CapaciInv desc;
select * from Tienda order by CapaciInv asc;
select * from Tienda where Instalaciones = 'SucursalCentro';
select * from Tienda where Instalaciones = 'SucursalNorte';
select * from Tienda where Instalaciones = 'SucursalSur';
select * from Tienda where Instalaciones = 'SucursalOeste';
select * from Tienda where CapaciInv > 14400;
select * from Tienda where CapaciInv <= 14400;
select * from Tienda where EstaOpe = 1;
select * from Tienda where EstaOpe = 0;
select max(CapaciInv), min(CapaciInv) from Tienda;
select avg(CapaciInv) from Tienda;
select * from Tienda where CodPostal >= '19496';
select * from Tienda where CodPostal < '19496';
select * from Tienda where Horario like '8:%';
select * from Tienda where Horario like '9:%';
select * from Tienda where Horario like '10:%';
select Estado, count(*) from Tienda group by Estado;
update Tienda set EstaOpe = 1 where IdT = 3;
delete from Tienda where IdT > 15;
alter table Tienda add column Encargado varchar(40);
alter table Tienda drop column Encargado;


create table Instalaciones(IDInst int auto_increment primary key, 
						   FechUltMante varchar(20) not null,
                           Capacidad bigint default 30 not null,
                           ResponAsig varchar(20) not null,
                           TipIns varchar(25) default 'Tecnologia' not null,
                           EstadoOperativo varchar(20) default 'Remodelacion' not null,
                           Horario varchar(20) default '8:00Am-8:00Pm' not null,
                           UbicaTienda varchar(20) default '1R_piso',
                           EstadoLimp text not null
);
 
insert into Instalaciones (FechUltMante,Capacidad,ResponAsig,
						   TipIns,EstadoOperativo,Horario,UbicaTienda,EstadoLimp)values
('01/02/2025',50,'Juana R','Papeleria','Operativa',default,'Planta_Baja','Limpio'),
('15/01/2025',30,'Carlos H',default,default,'9:00Am-7:00Pm',default,'Sucio'),
('20/03/2025',25,'Luis M','Sanitarios','Operativa','7:00Am-3:00Pm','Planta_Baja','Regular'),
('10/02/2025',60,'Maria L','Almacen','Operativa',default,'Zona_Trasera','Limpio'),
('22/01/2025',40,'Pedro S','Copia',default,'10:00Am-8:00Pm','Planta_Baja','Limpio'),
('02/02/2025',35,'Ana P','Cajas','Operativa','9:00Am-5:00Pm','Entrada','Regular'),
('11/03/2025',20,'Sofia J',default,'Operativa',default,default,'Limpio'),
('19/02/2025',70,'Manuel G','Sanitarios','Cerrado','7:00Am-3:00Pm','Planta_Baja','Sucio'),
('30/01/2025',80,'Karina T','Estacionamiento','Operativa','24hrs','Exterior','Regular'),
('05/03/2025',55,'Diego C','Papeleria','Operativa',default,'Planta_Baja','Limpio'),
('18/02/2025',45,'Robin K','Cajas','Operativa','9:00Am-7:00Pm','Entrada','Limpio'),
('27/01/2025',33,'Jose R','Almacen',default,default,'Zona_Trasera','Sucio'),
('14/03/2025',22,'Leticia V',default,'Operativa','10:00Am-8:00Pm',default,'Regular'),
('07/02/2025',90,'Ximena B','Estacionamiento','Operativa','24hrs','Exterior','Limpio'),
('25/01/2025',28,'Daniel E','Papeleria','Cerrado','9:00Am-5:00Pm','Planta_Baja','Sucio'),
('13/02/2025',48,'Raul M','Sanitarios','Operativa','7:00Am-3:00Pm','Planta_Baja','Limpio'),
('29/03/2025',32,'Marisol D','Copia','Operativa',default,'Planta_Baja','Regular'),
('09/03/2025',27,'Fernando O',default,default,'9:00Am-7:00Pm',default,'Sucio'),
('12/02/2025',58,'Cecilia T','Cajas','Operativa','8:00Am-6:00Pm','Entrada','Limpio'),
('03/03/2025',65,'Rodrigo P','Almacen','Operativa',default,'Zona_Trasera','Regular');
describe Instalaciones;
select * from Instalaciones;
select * from Instalaciones order by Capacidad desc;
select * from Instalaciones order by Capacidad asc;
select * from Instalaciones where Capacidad > 30;
select * from Instalaciones where Capacidad <= 30;
select * from Instalaciones where EstadoOperativo = 'Operativa';
select * from Instalaciones where EstadoOperativo = 'Cerrado';
select * from Instalaciones where EstadoOperativo = 'Remodelacion';
select * from Instalaciones where Horario like '8:00Am-%';
select * from Instalaciones where Horario like '9:00Am-%';
select * from Instalaciones where Horario like '7:00Am-%';
select * from Instalaciones where Horario like '10:00Am-%';
select max(Capacidad), min(Capacidad) from Instalaciones;
select avg(Capacidad) from Instalaciones;
select * from Instalaciones where UbicaTienda = '1R_piso';
select * from Instalaciones where UbicaTienda = 'Entrada';
select * from Instalaciones where UbicaTienda = 'Zona_Trasera';
select * from Instalaciones where UbicaTienda = 'Exterior';
select * from Instalaciones where EstadoLimp = 'Limpio';
select * from Instalaciones where EstadoLimp = 'Sucio';
select * from Instalaciones where EstadoLimp = 'Regular';
select * from Instalaciones where FechUltMante like '%/02/2025';
select * from Instalaciones where FechUltMante like '%/01/2025';
select * from Instalaciones where FechUltMante like '%/03/2025';
select EstadoOperativo, count(*) from Instalaciones group by EstadoOperativo;
update Instalaciones set EstadoLimp = 'Limpio' where IDInst = 1;
delete from Instalaciones where IDInst > 15;
alter table Instalaciones add column Nota text(10);
alter table Instalaciones drop column Nota;

create table Productos(IDProd int auto_increment primary key,
					   NombreProd varchar(40) not null,
                       TipoProd varchar(30) default 'Muebles' not null,
                       Marca varchar(30) not null,
                       Precio decimal(10,2) not null,
                       Stock int not null,
                       Ubicacion varchar(20) default 'Estante_A1' not null,
                       Proveedor varchar(30) not null
);
insert into Productos (NombreProd,TipoProd,Marca,Precio,Stock,Ubicacion,Proveedor) values
('LapiceraAzul1mm','Papeleria','BIC',12.50,200,default,'GrupoBIC'),
('CuadernoProfesionalRaya','Papeleria','Scribe',45.00,150,'Estante_A2','ScribeMex'),
('CorrectorLíquido','Papeleria','Norma',18.90,80,default,'Norma'),
('Laptop15.6"','Tecnologia','HP',14500.00,10,'Estante_Tec1','HpMexico'),
('MouseInalámbrico','Tecnologia','Logitech',350.30,30,'Estante_Tec2','Logitech'),
('TecladoMecánico','Tecnologia','Redragon',1820.12,12,'Estante_Tec2','RedragonLATAM'),
('Monitor24"','Tecnologia','Acer',2999.80,8,'Estante_Tec3','Acer'),
('SillaErgonómica',default,'OfiPro',1899.50,5,'Estante_M1','OfiPro'),
('EscritorioGamer',default,'XZEAL',2500.30,3,'Estante_M2','XZEAL'),
('ArchivadorMetálico',default,'TRIMETAL',1200.40,7,'Estante_M1','TRIMETAL'),
('ImpresoraMultifuncional','Tecnologia','Epson',3500.00,6,'Estante_Tec3','Epson'),
('Toner128A','Consumible','HP',890.50,25,default,'HPMexico'),
('MemoriaUSB32GB','Tecnologia','Kingston',160.00,50,'Estante_Tec1','Kingston'),
('Regla30cm','Papeleria','Maped',18.00,100,'A3','Maped'),
('Agenda2025','Papeleria','Scribe',120.00,60,'Estante_A4','ScribeMex'),
('CintaAdhesiva','Papeleria','3M',25.00,90,'Estante_A3','3M'),
('CargadorLaptopUniversal','Tecnologia','Koblenz',480.00,18,'Estante_Tec2','Koblenz'),
('AudifonosInalambricos','Tecnologia','Sony',1500.00,15,'Estante_Tec1','Sony'),
('CamaraWebHD','Tecnologia','Logitech',850.00,10,'Estante_Tec2','Logitech'),
('PaqueteDeHojasCarta','Papeleria','Hammermill',95.00,120,default,'Hammermill');
describe Productos;
select * from Productos;
select * from Productos order by Precio desc;
select * from Productos order by Precio asc;
select * from Productos where Stock > 50;
select * from Productos where Stock <= 50;
select * from Productos where TipoProd = 'Papeleria';
select * from Productos where TipoProd = 'Tecnologia';
select * from Productos where TipoProd = 'Muebles';
select * from Productos where Marca like 'S%';
select * from Productos where Marca like 'H%';
select * from Productos where Marca like 'A%';
select max(Precio), min(Precio) from Productos;
select avg(Precio) from Productos;
select * from Productos where Ubicacion like 'Estante_A%';
select * from Productos where Ubicacion like 'Estante_Tec%';
select * from Productos where Ubicacion like 'Estante_M%';
select * from Productos where Proveedor = 'Logitech';
select * from Productos where Proveedor = 'ScribeMex';
select * from Productos where Proveedor = 'HP';
select * from Productos where NombreProd like '%Lapicera%';
select * from Productos where NombreProd like '%Laptop%';
select * from Productos where NombreProd like '%Impresora%';
delete from Productos where IDProd > 15;
select TipoProd, count(*) from Productos group by TipoProd;
update Productos set Stock = Stock + 5 where IDProd = 2;
delete from Productos where IDProd = 18;
alter table Productos add column Garantia varchar(20);
alter table Productos drop column Garantia;

select c.Nombre as Cliente, p.NombreProd, p.Precio
from Cliente c inner join Productos p on c.IDCL = p.IDProd;
select p.NombreProd, t.Ciudad, t.Estado
from Productos p inner join Tienda t on p.IDProd = t.IdT;
select e.Nombre_Emp, t.Ciudad, t.Estado
from Empleado e inner join Tienda t on e.IdEmp = t.IdT;
select i.TipIns, i.EstadoOperativo, t.Ciudad, t.Estado
from Instalaciones i inner join Tienda t on i.IDInst = t.IdT;
select e.Nombre_Emp, c.Nombre as Cliente, p.NombreProd, t.Ciudad, i.TipIns
from Empleado e
cross join Cliente c
inner join Productos p on p.IDProd = c.IDCL
inner join Tienda t on t.IdT = p.IDProd
inner join Instalaciones i on i.IDInst = t.IdT
where e.IdEmp <= 5 and c.IDCL <= 5;
select e.Nombre_Emp, p.NombreProd, p.Precio
from Empleado e
left join Productos p on p.IDProd = e.IdEmp;
select e.Nombre_Emp, p.NombreProd, p.Precio
from Empleado e
right join Productos p on p.IDProd = e.IdEmp;