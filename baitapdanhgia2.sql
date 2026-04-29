
create database LibraryManagement;
use LibraryManagement;
create table readers(
 ma_doc_gia int primary key auto_increment,
 ho_ten char(50) not null,
 email char(50) not null unique,
 phone char(15) unique not null,
 ngay_sinh date null
);
create table books(
 ma_sach int primary key auto_increment,
 ten_sach char(50) not null,
 tac_gia char(50) not null,
 nam_xb year not null, 
 so_luong_hien_co int not null 
);
create table borrow_card(
 ma_phieu_muon int primary key auto_increment,
 ma_doc_gia int not null, 
 ngay_muon date not null,
 ngay_tra date not null,
 foreign key (ma_doc_gia) references readers(ma_doc_gia)
);
create table borrow_detail(
 ma_phieu_muon int not null,
 ma_sach int not null,
 trang_thai_sach char(10) not null, 
 tien_phi_muon decimal(10, 2) not null,
 primary key (ma_phieu_muon, ma_sach),
 foreign key (ma_phieu_muon) references borrow_card(ma_phieu_muon),
 foreign key (ma_sach) references books(ma_sach)
);
alter table readers
add dia_chi char(50) not null;
alter table books
change column nam_xb nam_phat_hanh year not null;
drop table borrow_detail;
drop table borrow_card;
insert into readers (ho_ten, email, phone, ngay_sinh, dia_chi) values
('huy quocz', 'huy@mail.com', '0901111111', '2000-01-01', 'ha noi'),
('bao khanh', 'bao@mail.com', '0902222222', '2001-02-02', 'tp hcm'),
('dat nguyen', 'dat@mail.com', '0903333333', '2002-03-03', 'da nang'),
('linh pham', 'linh@mail.com', '0904444444', '2003-04-04', 'hai phong'),
('an tran', 'an@mail.com', '0905555555', '2004-05-05', 'can tho');
insert into books (ten_sach, tac_gia, nam_phat_hanh, so_luong_hien_co) values
('kính vạn hoa', 'nguyễn nhật ánh', 2010, 10),
('mắt biếc', 'nguyễn nhật ánh', 2015, 15),
('lập trình sql căn bản', 'jack london', 2020, 20),
('tiếng gọi nơi hoang dã', 'jack london', 2022, 12),
('văn học hiện đại', 'tác giả x', 2023, 8);
insert into borrow_card (ma_doc_gia, ngay_muon, ngay_tra) values
(1, '2026-04-10', '2026-04-24'),
(2, '2026-04-15', '2026-04-29'),
(1, '2026-05-01', '2026-05-15'),
(3, '2024-03-01', '2024-03-15'),
(4, '2024-03-10', '2024-03-24');
insert into borrow_detail (ma_phieu_muon, ma_sach, trang_thai_sach, tien_phi_muon) values
(1, 1, 'mới', 10000.00),
(1, 3, 'cũ', 5000.00),
(2, 4, 'mới', 12000.00),
(3, 5, 'mới', 10000.00),
(4, 2, 'cũ', 5000.00),
(5, 3, 'mới', 10000.00);
update books
set so_luong_hien_co = so_luong_hien_co + 5
where tac_gia = 'nguyễn nhật ánh';
delete from readers
where email is null;
select *from books
where nam_phat_hanh between 2015 and 2023;
select r.ho_ten,
bc.ma_phieu_muon from readers r
join borrow_card bc on r.ma_doc_gia = bc.ma_doc_gia
where year(bc.ngay_muon) = 2026 and month(bc.ngay_muon) = 4;
select b.ten_sach
from books b
join borrow_detail bd on b.ma_sach = bd.ma_sach
where bd.ma_phieu_muon = 1; 
select distinct
    r.ho_ten,
    r.phone
from readers r
join borrow_card bc on r.ma_doc_gia = bc.ma_doc_gia
join borrow_detail bd on bc.ma_phieu_muon = bd.ma_phieu_muon
join books b on bd.ma_sach = b.ma_sach
where b.ten_sach = 'lập trình sql căn bản';
select
    bd.ma_phieu_muon,
    b.ten_sach,
    bd.trang_thai_sach
from books b
join borrow_detail bd on b.ma_sach = bd.ma_sach
where b.tac_gia = 'jack london';