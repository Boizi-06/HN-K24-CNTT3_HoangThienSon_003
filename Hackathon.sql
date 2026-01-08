create database hktit202;
use hktIt202;
-- drop database hktIt202;
create table Patient (
	patient_id varchar(5) primary key,
    patient_full_name varchar(100) not null,
    patient_dob DATE not null,
    patient_gender varchar(10) not null,
    patient_phone VARCHAR(15) not null unique
);  --  bangBenhNhan



create table doctors (
	doctor_id VARCHAR(5)primary key,
    doctor_full_name VARCHAR(100) not null,
    doctor_specialty VARCHAR(100)not null,
    doctor_phone VARCHAR(15) not null unique
);



create table Department (
	department_id VARCHAR(5) primary key,
    department_name VARCHAR(100) not null unique,
    department_location VARCHAR(100) not null
);



create table  Appointment (
	appointment_id int primary key auto_increment,
    patient_id VARCHAR(5) not null,
    foreign key(patient_id) references Patient(Patient_id),
    doctor_id VARCHAR(5) not null,
    foreign key(doctor_id) references doctors (doctor_id),
    department_id VARCHAR(5) not null,
     foreign key(department_id) references Department(department_id),
    appointment_date DATE not null,
    appointment_status VARCHAR(20) not null    
);


insert into Patient value 
('P001','Nguyễn Văn An','1995-03-15','Nam','0912345678'),
('P002','Trần Thị Bích','1998-07-22','Nữ','0923456789'),
('P003','Lê Hoàng Minh','1987-11-05','Nam','0934567890'),
('P004','Phạm Thu Hà','2000-01-18','Nữ','0945678901'),
('P005','Võ Quốc Huy','1992-09-30','Nam','0956789012');




insert into Doctors value 
('D001','BS. Nguyễn Thanh Tùng','Khoa Nội','0901112222'),
('D002','BS. Trần Minh Đức','Khoa Ngoại','0902223333'),
('D003','BS. Lê Thị Lan','Kho Nhi','0903334444'),
('D004','BS. Phạm Quốc Bảo','Khoa Tim mạch','0904445555'),
('D005','BS. Võ Hoàng Yến','Khoa Da liễu','0905556666');





insert into Department value 
('DP01','Khoa Nội','tầng 1'),
('DP02','Khoa Ngoại','tầng 2'),
('DP03','Khoa Nhi','tầng 3'), 
('DP04','Khoa Tim mạch','tầng 4'),
('DP05','Khoa Da liễu','tầng 5');

insert into Appointment (patient_id,doctor_id,department_id,appointment_date,appointment_status) value 
('P001','D001','DP01','2025-10-01','Completed'),
('P002','D002','DP02','2025-10-02','Completed'),
('P003','D003','DP03','2025-10-03','Pending'),
('P004','D004','DP04','2025-10-04','Cancelled'),
('P005','D005','DP05','2025-10-05','Completed');



/**  PHẦN 1  3.  Cập nhật thông tin bệnh nhân. Hãy viết câu lệnh 
cập nhật số điện thoại của khách hàng có patient_id = 'P003' thành "096536868".

**/

update  patient
set  patient_phone = '096536868'
where patient_id = 'P003';
select * from patient;



/**  PHẦN 1  4.   Do khách hàng đã thay đổi giờ hẹn, nên lịch hẹn có appointment_id = 3 bị huỷ,
 Hãy viết câu lệnh cập nhật appointment_status thành "Cancelled"

**/

update  Appointment
set   appointment_status =  "Cancelled"
where  appointment_id = 3;
select * from Appointment;


/**  PHẦN 1  5. Xóa dữ liệu có điều kiện. Viết câu lệnh xóa tất cả các bản ghi trong bảng Appointment có
 appointment_status là "Cancelled" và appointment_date trước ngày “2025-10-04”.

**/



delete from  Appointment
where   appointment_status = 'Cancelled' AND appointment_date < '2025-10-04';
select * from Appointment;

/** PHẦN 2  6. Liệt kê danh sách lịch hẹn: appointment_id,
 appointment_date, appointment_status có trạng thái là 
 'Completed' và ngày hẹn sau ngày “2025-10-01”
**/

select  
appointment_id , appointment_date ,  appointment_status
FROM  appointment
where  appointment_status =  'Completed' AND appointment_date > '2025-10-01';

/** PHẦN 2  7. Lấy thông tin patient_full_name, patient_phone, patient_gender
 của những bệnh nhân có số điện thoại bắt đầu bằng “09”.
**/
select  
 patient_full_name , patient_phone,   patient_gender
FROM  patient
where  patient_phone LIKE '091%';

/** PHẦN 2  8.Hiển thị danh sách tất cả các lịch hẹn gồm: appointment_id, patient_id, appointment_date. 
Kết quả sắp xếp theo (appointment_date) giảm dần.
**/



select  
  appointment_id, patient_id,   appointment_date
FROM  appointment
order by appointment_date DESC;

/** PHẦN 2  9. Lấy 3 bản ghi đầu tiên trong bảng Appointment có appointment_status là 'Completed'
**/

SELECT *  FROM Appointment 
where appointment_status= 'Completed'
LIMIT 3;

/** PHẦN 2  CÂU 10            Hiển thị thông tin gồm mã bệnh nhân (patient_id)
 và họ tên bệnh nhân (patient_full_name) từ bảng Patient, bỏ qua 2 bản ghi đầu tiên
 và lấy 3 bản ghi tiếp theo (sử dụng LIMIT và OFFSET).
**/

SELECT patient_id AS MaBenhNhan , patient_full_name as TenBenhNhan  FROM Patient 
LIMIT 3 OFFSET 2;

/** 11.             Hiển thị danh sách lịch hẹn gồm: appointment_id, patient_full_name
 (từ bảng Patient), doctor_id và appointment_date. Chỉ lấy những lịch hẹn có
 appointment_status = 'Completed'. **/
 
 
 select 
 a.appointment_id as MaBenhAn, 
 p.patient_full_name as TenbanhNhan, 
 a.doctor_id as tenBacSi ,  
 a.appointment_date as Ngayhen
 from appointment a
 join patient p on  a.patient_id = p.patient_id
 where a.appointment_status = 'Completed';
 
 
 
 /**12. Liệt kê tất cả các bác sĩ trong hệ thống gồm: doctor_id, 
 doctor_full_name và appointment_id tương ứng (nếu có). 
 Kết quả phải bao gồm cả những bác sĩ chưa từng có lịch hẹn.
 **/
 
 select 
 d.doctor_id as MaSo,
 d.doctor_full_name as tenBacsi,
 a.appointment_id as MaHoso
 from doctors d
 left join appointment a
 on d.doctor_id = a.doctor_id;
 
 
 
  /**13.Tính tổng số lịch hẹn theo từng (appointment_status). 
  Kết quả hiển thị 2 cột: appointment_status và Total_Appointment.
 **/
 
 select 
 appointment_status as TrangThai,
 count(Appointment_id) as Total_Appointment
 from appointment
 group by appointment_status;
 
   /**14.Thống kê số lượng lịch hẹn của mỗi bệnh nhân. Hiển thị patient_id và Count_Appointment.
   Chỉ hiện những bệnh nhân có từ 2 lịch hẹn trở lên.
 **/
--  --thêm du liệu mẫu đêr demo
 
 insert into Appointment (patient_id,doctor_id,department_id,appointment_date,appointment_status) value 
('P001','D001','DP02','2025-10-06','Completed');
 
 select 
 patient_id as MabenhNhan,
count(patient_id) as Count_Appointment
from Appointment
group by patient_id
having count(patient_id) >=2;


   /**15.Lấy thông tin các lịch hẹn gồm: (appointment_id, appointment_date, doctor_id) 
   có appointment_date muộn hơn ngày hẹn trung bình của tất cả các lịch hẹn trong bảng Appointment.
 **/

select 
appointment_id as MaBenhAn,
appointment_date as NgayHen,
doctor_id as MaBacSi
from appointment
where appointment_date > (select avg(appointment_date) from appointment);


  /**16. Hiển thị patient_full_name và patient_phone của những bệnh nhân đã 
  từng khám tại khoa có department_name là “Khoa nội”.
￮     Gợi ý: Truy vấn department_id từ bảng Department 
kết hợp với Appointment để lấy danh sách patient_id.
 **/


select distinct
p.patient_full_name as tenBenhNhan,
p.patient_phone as SodienThoai
from patient p
join appointment a on p.patient_id = a.appointment_id
join department d on a.department_id = d.department_id
where d.department_name = 'Khoa Nội';
 
