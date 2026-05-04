create database ClinicManagement;
use ClinicManagement;

create table Medicine (
	 id_medicine int primary key auto_increment,
     name_medicine varchar(100),
     unit decimal(18,2),
     price int ,
	 quantity_of_calculation int 

);

create table Patient(
	id_Patient int primary key auto_increment,
    full_name varchar(200),
    birthday date,
    number_phone varchar(10),
    address varchar(255)
);

create table Medical_Record(
	id_Medical_Record int primary key auto_increment,
    date_examination date,
    diagnosis_disease varchar(255)
);

create table  Prescription_Detail (
    recordID varchar(10),
    medicineID varchar(10),
    quantityDispensed int,
    dosage varchar(100),
    primary key (recordID, medicineID),
    foreign key (recordID) references medical_Record(recordID),
    foreign key (medicineID) references medicine(medicineID)
    );



alter table Patient
add ma_BHYT varchar(20);

alter table Ten_Bang
change column `Đơn vị tính` Don_Vi VARCHAR(255);

drop table if exists  Prescription_Detail;
drop table if exists Medical_Record;

insert into Medicine (id_medicine,name_medicine,unit,price,quantity_of_calculation)
values
(1,'Nguyen Van A', 'viên','100',0),
(2,'Nguyen Van B', 'hộp','150',0),
(3,'Nguyen Van C', 'viên','300',0),
(4,'Nguyen Van D', 'chai','500',0),
(5,'Nguyen Van E', 'viên','100',0);

insert into Medical_Record ( date_examination,diagnosis_disease)
values
('2025-04-07','Cảm '),
('2025-05','Da Day '),
('2026-01-17','Ung Thu '),
('2023-12-06','Suy Than '),
('2015-11-04','Lao phoi ');


insert into Prescription_Detail ( quantityDispensed,dosage)
values
('10','null'),
('12','null'),
('8','null'),
('4','null'),
('5','null');

update Medicine
set price = price * 1.05
where  unit = 'hop';

delete from Patient
where phone = 'null';

select * from

