use customers;

drop table if exists pharmacy_inventory;

create table pharmacy_inventory (
    inventory_id int auto_increment primary key,
    drug_name varchar(255),
    batch_number varchar(50),
    expiry_date date,
    quantity int
);

insert into pharmacy_inventory(drug_name, batch_number, expiry_date, quantity)
values
('Paracetamol', 'B001', '2026-01-10', 100),
('Paracetamol', 'B002', '2026-05-15', 150),
('Aspirin', 'B003', '2025-12-01', 80),
('Vitamin C', 'B004', '2027-03-20', 200),
('Amoxicillin', 'B005', '2025-09-30', 60),
('Aspirin', 'B006', '2026-07-18', 120),
('Vitamin C', 'B007', '2027-11-11', 170);

explain
select *
from pharmacy_inventory
where drug_name = 'Paracetamol'
and expiry_date = '2026-01-10';

create index idx_drug_name
on pharmacy_inventory(drug_name);

create index idx_expiry_date
on pharmacy_inventory(expiry_date);

explain
select *
from pharmacy_inventory
where drug_name = 'Paracetamol'
and expiry_date = '2026-01-10';

drop index idx_drug_name
on pharmacy_inventory;

drop index idx_expiry_date
on pharmacy_inventory;

create index idx_drug_expiry
on pharmacy_inventory(drug_name, expiry_date);

-- 2 Index đơn độc lập giúp tăng tốc từng cột riêng nhưng MySQL có thể phải lọc thêm dữ liệu.
-- Composite Index tối ưu hơn cho query dùng đồng thời cả 2 cột.
-- Composite Index thường cho tốc độ truy vấn nhanh hơn và giảm số dòng cần quét.

explain
select *
from pharmacy_inventory
where drug_name = 'Paracetamol'
and expiry_date = '2026-01-10';

explain
select *
from pharmacy_inventory
where drug_name like '%mol%';
-- Làm index gần như bị vô hiệu hóa vì: ký tự % đầu chuỗi,
-- MySQL không xác định được điểm bắt đầu tìm kiếm.
explain
select *
from pharmacy_inventory
where drug_name like 'Para%';

alter table pharmacy_inventory
add fulltext(drug_name);

explain
select *
from pharmacy_inventory
where match(drug_name)
against('Paracetamol');

select *
from pharmacy_inventory;