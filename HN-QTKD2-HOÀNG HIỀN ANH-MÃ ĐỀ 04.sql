create database HospitalManagement;
use HospitalManagement;
-- câu 1
create table Patients(
patient_Id varchar(10) primary key,
full_name varchar(100) not null,
dob date,
gender enum('nam','nu') default'nam',
phone_number varchar(15) unique
);

create table Doctors(
doctor_Id varchar(10) primary key,
full_name varchar(100) not null,
specialization varchar(50),
year_ofexperience int not null
);

create table medicalrecords(
foreign key patient(id) references patients,
foreign key doctor(id) references doctors,
examdate date,
diagnosis varchar(255),
fee decimal (10,2),
primary key (patientid, doctorid)
);

-- câu 2

insert into patients (patient_Id,full_name,dob,gender,phone_number)
value 
('BN01', 'Nguyen Van An', '1990-01-01', 'Nam', '0901111111'),
('BN02', 'Tran Thi Binh', '1995-05-05', 'Nu', '0902222222'),
('BN03', 'Le Van Cuong', '1985-08-20', 'Nam', '0903333333'),
('BN04', 'Pham Thi Dung', '2000-12-10', 'Nu', '0904444444'),
('BN05', 'Hoang Van Em', '1998-02-28', 'Nam', '0905555555');

insert into doctors (doctor_Id,full_name,specialization,year_ofexperience)
value
('BS01', 'Dr. House', 'Noi Khoa', 10),
('BS02', 'Dr. Strange', 'Ngoai Khoa', 15),
('BS03', 'Dr. Watson', 'Nhi Khoa', 5);

insert into MedicalRecords (patient_id ,doctor_id,examdate,diagnosis,fee)
value
('BN01', 'BS01', '2023-05-01', 'Viem Hong', 500.00),
('BN01', 'BS02', '2023-05-05', 'Gay Xuong', 1500.00),
('BN02', 'BS01', '2023-06-10', 'Cam Cum', 300.00),
('BN02', 'BS03', '2023-06-12', 'Sot Xuat Huyet', 800.00),
('BN03', 'BS02', '2023-07-01', 'Dau Ruot Thua', 2000.00),
('BN04', 'BS01', '2023-07-05', 'Dau Dau', 400.00),
('BN05', 'BS01', '2023-07-10', 'Roi loan tieu hoa', 450.00);

-- câu3

update doctors
set years_ofexperience = 12
where doctor_id = 'BS02';

update medicalrecords
set diagnosis = 'gay xuong tay'
where patient_id = 'BN01' and doctor_id = 'BS02';

delete from medicalrecords
where patient_id = 'BN05' and doctor_id = 'BS01';

-- câu 4
select patient_id,full_name,dob
from patient
where gender ='nam';

select doctor_id,full_name,specialization
from doctor
where specialization ='noi khoa';

select patient_id,doctor_id,fee
from medicalrecords
where fee >1000;

select patient_id,full_name
from patient
where fullname like '%Thi%';

select patient_id,doctor_id,fee
from medicalrecords
order by fee desc;

select top1 doctor_id,full_name,specialization
from doctors
order by year_ofexperience asc;