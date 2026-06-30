USE auto_company_project2;

SET FOREIGN_KEY_CHECKS = 0;

TRUNCATE TABLE sale;
TRUNCATE TABLE inventory_record;
TRUNCATE TABLE vehicle_contains_part_instance;
TRUNCATE TABLE supplier_supplies_part;
TRUNCATE TABLE model_requires_part;
TRUNCATE TABLE customer_phone;
TRUNCATE TABLE part_instance;
TRUNCATE TABLE vehicle;
TRUNCATE TABLE customer;
TRUNCATE TABLE dealer;
TRUNCATE TABLE supplier_plant;
TRUNCATE TABLE supplier;
TRUNCATE TABLE part;
TRUNCATE TABLE model;
TRUNCATE TABLE manufacturing_plant;
TRUNCATE TABLE brand;

SET FOREIGN_KEY_CHECKS = 1;

INSERT INTO brand (brand_id, brand_name) VALUES
(1, 'Apex Motors'),
(2, 'Boreal Auto'),
(3, 'Crest Mobility'),
(4, 'DriftWorks'),
(5, 'Echo Motors'),
(6, 'Falcon Automotive'),
(7, 'Horizon Cars'),
(8, 'Ion Electric'),
(9, 'Nova Motors'),
(10, 'Summit Trucks');

INSERT INTO model
  (model_id, brand_id, model_name, body_type, model_year, model_base_price)
VALUES
(1, 1, 'Atlas', 'SUV', 2024, 36000.00),
(2, 1, 'Breeze', 'convertible', 2024, 42000.00),
(3, 2, 'Metro', 'sedan', 2024, 28000.00),
(4, 2, 'Trail', 'SUV', 2025, 39000.00),
(5, 3, 'Volt', 'hatchback', 2024, 26000.00),
(6, 3, 'Solace', 'sedan', 2025, 31000.00),
(7, 4, 'Wave', 'convertible', 2025, 45000.00),
(8, 4, 'Hauler', 'truck', 2024, 41000.00),
(9, 5, 'Glide', 'sedan', 2026, 33000.00),
(10, 5, 'Peak', 'SUV', 2026, 47000.00),
(11, 6, 'Arrow', 'coupe', 2025, 52000.00),
(12, 6, 'Terra', 'SUV', 2025, 58000.00),
(13, 7, 'City', 'hatchback', 2024, 24000.00),
(14, 7, 'Coast', 'convertible', 2026, 48000.00),
(15, 8, 'Spark', 'EV', 2025, 36000.00),
(16, 8, 'Orbit', 'SUV', 2026, 52000.00),
(17, 9, 'Prime', 'sedan', 2024, 37000.00),
(18, 9, 'Rover', 'SUV', 2026, 61000.00),
(19, 10, 'Ridge', 'truck', 2025, 55000.00),
(20, 10, 'Sun', 'convertible', 2026, 50000.00);

INSERT INTO manufacturing_plant
  (manufacturing_plant_id, manufacturing_plant_name, city, street, zip_code)
VALUES
(1, 'Detroit Assembly Center', 'Detroit', '100 Motor Way', '48201'),
(2, 'Austin Final Assembly', 'Austin', '200 Lone Star Rd', '73301'),
(3, 'Fremont Vehicle Plant', 'Fremont', '300 Bay Factory Dr', '94536'),
(4, 'Atlanta Manufacturing Hub', 'Atlanta', '400 Peach Ave', '30301'),
(5, 'Chicago Assembly Plant', 'Chicago', '500 Lake Shore Dr', '60601'),
(6, 'Phoenix Vehicle Works', 'Phoenix', '600 Desert Loop', '85001'),
(7, 'Seattle Mobility Plant', 'Seattle', '700 Rainier St', '98101'),
(8, 'Denver Truck Plant', 'Denver', '800 Mountain Rd', '80201'),
(9, 'Nashville Production Center', 'Nashville', '900 Music Row', '37201'),
(10, 'San Diego EV Plant', 'San Diego', '1000 Pacific Blvd', '92101');

INSERT INTO vehicle
  (VIN, model_id, manufacturing_plant_id, manufacturing_date, current_status, color)
VALUES
('1HGBH41JXMN000001', 1, 1, '2023-11-15', 'in_inventory', 'black'),
('1HGBH41JXMN000002', 2, 2, '2023-11-20', 'in_inventory', 'red'),
('1HGBH41JXMN000003', 3, 3, '2024-04-10', 'in_inventory', 'silver'),
('1HGBH41JXMN000004', 4, 4, '2024-04-20', 'in_inventory', 'blue'),
('1HGBH41JXMN000005', 5, 5, '2023-12-10', 'in_inventory', 'white'),
('1HGBH41JXMN000006', 6, 6, '2024-02-15', 'in_inventory', 'gray'),
('1HGBH41JXMN000007', 7, 7, '2025-01-05', 'in_inventory', 'yellow'),
('1HGBH41JXMN000008', 8, 8, '2025-01-25', 'in_inventory', 'green'),
('1HGBH41JXMN000009', 9, 9, '2025-03-30', 'in_inventory', 'black'),
('1HGBH41JXMN000010', 10, 10, '2025-04-20', 'in_inventory', 'silver'),
('1HGBH41JXMN000011', 11, 1, '2025-05-20', 'in_inventory', 'red'),
('1HGBH41JXMN000012', 12, 2, '2025-06-20', 'in_inventory', 'white'),
('1HGBH41JXMN000013', 13, 3, '2025-07-15', 'in_inventory', 'blue'),
('1HGBH41JXMN000014', 14, 4, '2025-08-10', 'in_inventory', 'black'),
('1HGBH41JXMN000015', 15, 5, '2024-12-20', 'in_inventory', 'silver'),
('1HGBH41JXMN000016', 16, 6, '2025-10-15', 'in_inventory', 'green'),
('1HGBH41JXMN000017', 17, 7, '2025-11-15', 'in_inventory', 'gray'),
('1HGBH41JXMN000018', 18, 8, '2025-12-20', 'in_inventory', 'blue'),
('1HGBH41JXMN000019', 19, 9, '2026-01-15', 'in_inventory', 'black'),
('1HGBH41JXMN000020', 20, 10, '2026-02-10', 'in_inventory', 'red'),
('1HGBH41JXMN000021', 2, 1, '2026-02-20', 'in_inventory', 'white'),
('1HGBH41JXMN000022', 7, 2, '2026-03-01', 'in_inventory', 'yellow'),
('1HGBH41JXMN000023', 14, 3, '2026-03-18', 'in_inventory', 'blue'),
('1HGBH41JXMN000024', 20, 4, '2026-03-25', 'in_inventory', 'orange'),
('1HGBH41JXMN000025', 2, 5, '2025-05-15', 'in_inventory', 'red'),
('1HGBH41JXMN000026', 7, 6, '2026-04-01', 'in_inventory', 'black'),
('1HGBH41JXMN000027', 14, 7, '2024-11-15', 'in_inventory', 'silver'),
('1HGBH41JXMN000028', 20, 8, '2026-04-15', 'in_inventory', 'white'),
('1HGBH41JXMN000029', 4, 9, '2025-05-15', 'in_inventory', 'green'),
('1HGBH41JXMN000030', 12, 10, '2026-03-20', 'in_inventory', 'gray'),
('1HGBH41JXMN000031', 16, 1, '2026-05-10', 'in_inventory', 'blue'),
('1HGBH41JXMN000032', 18, 2, '2026-05-12', 'in_inventory', 'black');

INSERT INTO part (part_id, part_type, part_name) VALUES
(1, 'transmission', 'Eight-Speed Automatic Transmission'),
(2, 'engine', 'Turbocharged Gasoline Engine'),
(3, 'battery', 'High-Capacity Battery Pack'),
(4, 'tire', 'All-Season Tire Set'),
(5, 'brake', 'Electronic Brake System'),
(6, 'airbag', 'Advanced Airbag Module'),
(7, 'infotainment', 'Connected Infotainment Unit'),
(8, 'steering', 'Electric Power Steering'),
(9, 'suspension', 'Adaptive Suspension Kit'),
(10, 'charging', 'Fast Charging Module'),
(11, 'cooling', 'Thermal Cooling Assembly'),
(12, 'fuel', 'High-Pressure Fuel Pump'),
(13, 'sensor', 'Driver Assistance Sensor'),
(14, 'seat', 'Heated Seat Assembly'),
(15, 'body', 'Aluminum Body Panel');

INSERT INTO supplier (supplier_id, supplier_name, contact_info) VALUES
(1, 'Precision Transmission Group', 'parts@precision-transmission.example'),
(2, 'Northstar Engine Supply', 'sales@northstar-engine.example'),
(3, 'VoltCore Battery Systems', 'support@voltcore.example'),
(4, 'Metro Powertrain', 'contact@metropowertrain.example'),
(5, 'RoadGrip Components', 'orders@roadgrip.example'),
(6, 'SafeStop Brake Systems', 'service@safestop.example'),
(7, 'CabinTech Safety', 'info@cabintech.example'),
(8, 'SteerRight Mobility', 'contact@steerright.example'),
(9, 'ChargeWave Electronics', 'sales@chargewave.example'),
(10, 'BodyCraft Panels', 'orders@bodycraft.example');

INSERT INTO supplier_plant
  (supplier_plant_id, supplier_id, supplier_plant_name, city, street, zip_code)
VALUES
(1, 1, 'Precision Detroit Plant', 'Detroit', '10 Gearbox Ave', '48202'),
(2, 2, 'Northstar Cleveland Plant', 'Cleveland', '20 Engine Rd', '44101'),
(3, 3, 'VoltCore Reno Plant', 'Reno', '30 Battery Pkwy', '89501'),
(4, 4, 'Metro Columbus Plant', 'Columbus', '40 Powertrain Dr', '43201'),
(5, 5, 'RoadGrip Akron Plant', 'Akron', '50 Tire St', '44301'),
(6, 6, 'SafeStop Toledo Plant', 'Toledo', '60 Brake Blvd', '43601'),
(7, 7, 'CabinTech Boise Plant', 'Boise', '70 Safety Ln', '83701'),
(8, 8, 'SteerRight Portland Plant', 'Portland', '80 Steering Way', '97201'),
(9, 9, 'ChargeWave San Jose Plant', 'San Jose', '90 Silicon Ct', '95101'),
(10, 10, 'BodyCraft Tulsa Plant', 'Tulsa', '100 Panel Rd', '74101');

INSERT INTO part_instance
  (part_instance_id, part_id, supplier_plant_id, production_date, lot_no)
VALUES
(1, 1, 1, '2025-02-05', 'LOT-TR-2025-FEB-A'),
(2, 1, 1, '2025-02-06', 'LOT-TR-2025-FEB-A'),
(3, 1, 1, '2025-02-07', 'LOT-TR-2025-FEB-A'),
(4, 1, 1, '2025-02-08', 'LOT-TR-2025-FEB-A'),
(5, 1, 1, '2025-02-09', 'LOT-TR-2025-FEB-A'),
(6, 1, 1, '2025-02-10', 'LOT-TR-2025-FEB-B'),
(7, 1, 1, '2025-02-11', 'LOT-TR-2025-FEB-B'),
(8, 1, 1, '2025-02-12', 'LOT-TR-2025-FEB-B'),
(9, 1, 1, '2025-02-13', 'LOT-TR-2025-FEB-B'),
(10, 1, 1, '2025-02-14', 'LOT-TR-2025-FEB-B'),
(11, 1, 1, '2024-01-10', 'LOT-TR-2024-JAN-A'),
(12, 1, 1, '2024-02-10', 'LOT-TR-2024-FEB-A'),
(13, 1, 1, '2024-03-10', 'LOT-TR-2024-MAR-A'),
(14, 1, 1, '2024-04-10', 'LOT-TR-2024-APR-A'),
(15, 1, 1, '2024-05-10', 'LOT-TR-2024-MAY-A'),
(16, 1, 1, '2024-06-10', 'LOT-TR-2024-JUN-A'),
(17, 1, 1, '2025-07-10', 'LOT-TR-2025-JUL-A'),
(18, 1, 1, '2025-08-10', 'LOT-TR-2025-AUG-A'),
(19, 1, 1, '2025-09-10', 'LOT-TR-2025-SEP-A'),
(20, 1, 1, '2025-10-10', 'LOT-TR-2025-OCT-A'),
(21, 1, 1, '2025-11-10', 'LOT-TR-2025-NOV-A'),
(22, 1, 1, '2025-12-10', 'LOT-TR-2025-DEC-A'),
(23, 1, 1, '2026-01-10', 'LOT-TR-2026-JAN-A'),
(24, 1, 1, '2026-02-10', 'LOT-TR-2026-FEB-A'),
(25, 1, 1, '2026-03-10', 'LOT-TR-2026-MAR-A'),
(26, 1, 1, '2026-03-11', 'LOT-TR-2026-MAR-B'),
(27, 1, 1, '2026-03-12', 'LOT-TR-2026-MAR-B'),
(28, 1, 1, '2026-04-10', 'LOT-TR-2026-APR-A'),
(29, 1, 1, '2026-04-11', 'LOT-TR-2026-APR-A'),
(30, 1, 1, '2026-04-12', 'LOT-TR-2026-APR-B'),
(31, 1, 1, '2026-05-10', 'LOT-TR-2026-MAY-A'),
(32, 1, 1, '2026-05-11', 'LOT-TR-2026-MAY-A'),
(33, 2, 4, '2024-01-05', 'LOT-EN-2024-JAN-A'),
(34, 2, 4, '2024-02-05', 'LOT-EN-2024-FEB-A'),
(35, 2, 4, '2024-03-05', 'LOT-EN-2024-MAR-A'),
(36, 2, 4, '2024-04-05', 'LOT-EN-2024-APR-A'),
(37, 2, 4, '2024-05-05', 'LOT-EN-2024-MAY-A'),
(38, 2, 4, '2024-06-05', 'LOT-EN-2024-JUN-A'),
(39, 2, 4, '2025-01-05', 'LOT-EN-2025-JAN-A'),
(40, 2, 4, '2025-02-05', 'LOT-EN-2025-FEB-A'),
(41, 2, 4, '2025-03-05', 'LOT-EN-2025-MAR-A'),
(42, 2, 4, '2025-04-05', 'LOT-EN-2025-APR-A'),
(43, 4, 5, '2025-05-05', 'LOT-TI-2025-MAY-A'),
(44, 4, 5, '2025-06-05', 'LOT-TI-2025-JUN-A'),
(45, 4, 5, '2025-07-05', 'LOT-TI-2025-JUL-A'),
(46, 4, 5, '2025-08-05', 'LOT-TI-2025-AUG-A'),
(47, 4, 5, '2025-09-05', 'LOT-TI-2025-SEP-A'),
(48, 4, 5, '2025-10-05', 'LOT-TI-2025-OCT-A'),
(49, 4, 5, '2025-11-05', 'LOT-TI-2025-NOV-A'),
(50, 4, 5, '2025-12-05', 'LOT-TI-2025-DEC-A'),
(51, 4, 5, '2026-01-05', 'LOT-TI-2026-JAN-A'),
(52, 4, 5, '2026-02-05', 'LOT-TI-2026-FEB-A'),
(53, 5, 6, '2026-02-15', 'LOT-BR-2026-FEB-A'),
(54, 5, 6, '2026-02-16', 'LOT-BR-2026-FEB-A'),
(55, 5, 6, '2026-02-17', 'LOT-BR-2026-FEB-A'),
(56, 5, 6, '2026-03-01', 'LOT-BR-2026-MAR-A'),
(57, 5, 6, '2026-03-02', 'LOT-BR-2026-MAR-A'),
(58, 5, 6, '2026-03-03', 'LOT-BR-2026-MAR-A'),
(59, 5, 6, '2026-04-01', 'LOT-BR-2026-APR-A'),
(60, 5, 6, '2026-04-02', 'LOT-BR-2026-APR-A'),
(61, 5, 6, '2026-04-03', 'LOT-BR-2026-APR-B'),
(62, 5, 6, '2026-04-04', 'LOT-BR-2026-APR-B'),
(63, 6, 7, '2026-05-01', 'LOT-AI-2026-MAY-A'),
(64, 6, 7, '2026-05-02', 'LOT-AI-2026-MAY-A'),
(65, 7, 7, '2026-05-05', 'LOT-IF-2026-MAY-A'),
(66, 8, 8, '2026-05-06', 'LOT-ST-2026-MAY-A'),
(67, 9, 8, '2026-05-07', 'LOT-SU-2026-MAY-A'),
(68, 10, 9, '2026-05-08', 'LOT-CH-2026-MAY-A'),
(69, 11, 9, '2026-05-09', 'LOT-CO-2026-MAY-A'),
(70, 13, 10, '2026-05-10', 'LOT-SE-2026-MAY-A'),
(71, 14, 10, '2026-05-11', 'LOT-SA-2026-MAY-A'),
(72, 15, 10, '2026-05-12', 'LOT-BD-2026-MAY-A');

INSERT INTO dealer (dealer_id, dealer_name, city, street, zip_code) VALUES
(1, 'Capital Auto Mall', 'Washington', '10 Capitol Ave', '20001'),
(2, 'Lakeside Motors', 'Chicago', '20 Lake St', '60602'),
(3, 'Bay City Dealers', 'San Francisco', '30 Market St', '94102'),
(4, 'Desert Ridge Auto', 'Phoenix', '40 Cactus Rd', '85002'),
(5, 'Mountain View Cars', 'Denver', '50 Summit Ave', '80202'),
(6, 'Peachtree Auto Group', 'Atlanta', '60 Peachtree St', '30302'),
(7, 'Emerald City Motors', 'Seattle', '70 Pine St', '98102'),
(8, 'Music Row Auto', 'Nashville', '80 Broadway', '37202'),
(9, 'Pacific Drive Motors', 'San Diego', '90 Harbor Dr', '92102'),
(10, 'Lone Star Dealers', 'Austin', '100 Congress Ave', '73302');

INSERT INTO customer
  (customer_id, first_name, last_name, city, street, zip_code, gender, annual_income)
VALUES
(1, 'Mina', 'Kim', 'Seattle', '101 Pine St', '98103', 'female', 72000.00),
(2, 'Daniel', 'Lee', 'Austin', '102 Congress Ave', '73303', 'male', 95000.00),
(3, 'Sarah', 'Park', 'Chicago', '103 Lake St', '60603', 'female', 58000.00),
(4, 'Jason', 'Choi', 'Denver', '104 Summit Ave', '80203', 'male', 125000.00),
(5, 'Alex', 'Morgan', 'San Diego', '105 Harbor Dr', '92103', 'nonbinary', 88000.00),
(6, 'Grace', 'Han', 'Atlanta', '106 Peachtree St', '30303', 'female', 43000.00),
(7, 'Ethan', 'Kang', 'Phoenix', '107 Desert Rd', '85003', 'male', 67000.00),
(8, 'Olivia', 'Jung', 'Nashville', '108 Music Row', '37203', 'female', 110000.00),
(9, 'Noah', 'Shin', 'Fremont', '109 Bay Dr', '94537', 'male', 152000.00),
(10, 'Ava', 'Yoon', 'Detroit', '110 Motor Way', '48203', 'female', 39000.00),
(11, 'Liam', 'Seo', 'Boston', '111 Atlantic Ave', '02108', 'male', 82000.00),
(12, 'Emma', 'Lim', 'Portland', '112 River Rd', '97202', 'female', 76000.00),
(13, 'Mason', 'Baek', 'Reno', '113 Sierra St', '89502', 'male', 99000.00),
(14, 'Sophia', 'Cho', 'Tulsa', '114 Route 66', '74102', 'female', 134000.00),
(15, 'Lucas', 'Hong', 'Cleveland', '115 Erie St', '44102', 'male', 52000.00),
(16, 'Isabella', 'Moon', 'Columbus', '116 High St', '43202', 'female', 61000.00),
(17, 'Henry', 'Oh', 'Boise', '117 Grove St', '83702', 'male', 145000.00),
(18, 'Mia', 'Ryu', 'San Jose', '118 Silicon Ct', '95102', 'female', 118000.00),
(19, 'Elijah', 'Nam', 'Akron', '119 Rubber Ave', '44302', 'male', 47000.00),
(20, 'Chloe', 'Kwon', 'Washington', '120 Capitol Ave', '20002', 'unknown', 90000.00);

INSERT INTO customer_phone (customer_id, phone_number) VALUES
(1, '206-555-0101'),
(1, '206-555-0102'),
(2, '512-555-0102'),
(3, '312-555-0103'),
(4, '303-555-0104'),
(5, '619-555-0105'),
(6, '404-555-0106'),
(7, '602-555-0107'),
(8, '615-555-0108'),
(9, '510-555-0109'),
(10, '313-555-0110'),
(11, '617-555-0111'),
(12, '503-555-0112'),
(13, '775-555-0113'),
(14, '918-555-0114'),
(15, '216-555-0115'),
(16, '614-555-0116'),
(17, '208-555-0117'),
(18, '408-555-0118'),
(19, '330-555-0119'),
(20, '202-555-0120');

INSERT INTO model_requires_part (model_id, part_id)
SELECT model_id, 1 FROM model;

INSERT INTO model_requires_part (model_id, part_id) VALUES
(1, 2), (1, 4), (1, 5), (1, 6),
(2, 2), (2, 4), (2, 5), (2, 6),
(3, 2), (3, 4), (3, 5), (3, 6),
(4, 2), (4, 4), (4, 5), (4, 6),
(5, 2), (5, 4), (5, 5), (5, 6),
(6, 2), (6, 4), (6, 7), (6, 8),
(7, 2), (7, 4), (7, 7), (7, 8),
(8, 2), (8, 4), (8, 7), (8, 8),
(9, 2), (9, 4), (9, 7), (9, 8),
(10, 2), (10, 4), (10, 7), (10, 8),
(11, 3), (11, 5), (11, 9), (11, 10),
(12, 3), (12, 5), (12, 9), (12, 10),
(13, 3), (13, 5), (13, 9), (13, 10),
(14, 3), (14, 5), (14, 9), (14, 10),
(15, 3), (15, 5), (15, 9), (15, 10),
(16, 3), (16, 6), (16, 10), (16, 13),
(17, 3), (17, 6), (17, 10), (17, 13),
(18, 3), (18, 6), (18, 10), (18, 13),
(19, 3), (19, 6), (19, 10), (19, 13),
(20, 3), (20, 6), (20, 10), (20, 13);

INSERT INTO supplier_supplies_part (supplier_id, part_id) VALUES
(1, 1),
(2, 2), (2, 6), (2, 7),
(3, 3), (3, 10), (3, 13),
(4, 2), (4, 3), (4, 11),
(5, 4), (5, 9), (5, 15),
(6, 5), (6, 12), (6, 13),
(7, 6), (7, 7), (7, 14),
(8, 8), (8, 9), (8, 15),
(9, 10), (9, 11), (9, 12),
(10, 13), (10, 14), (10, 15);

INSERT INTO vehicle_contains_part_instance (part_instance_id, VIN) VALUES
(1, '1HGBH41JXMN000001'),
(2, '1HGBH41JXMN000002'),
(3, '1HGBH41JXMN000003'),
(4, '1HGBH41JXMN000004'),
(5, '1HGBH41JXMN000005'),
(6, '1HGBH41JXMN000006'),
(7, '1HGBH41JXMN000007'),
(8, '1HGBH41JXMN000008'),
(9, '1HGBH41JXMN000009'),
(10, '1HGBH41JXMN000010'),
(11, '1HGBH41JXMN000011'),
(12, '1HGBH41JXMN000012'),
(13, '1HGBH41JXMN000013'),
(14, '1HGBH41JXMN000014'),
(15, '1HGBH41JXMN000015'),
(16, '1HGBH41JXMN000016'),
(17, '1HGBH41JXMN000017'),
(18, '1HGBH41JXMN000018'),
(19, '1HGBH41JXMN000019'),
(20, '1HGBH41JXMN000020'),
(21, '1HGBH41JXMN000021'),
(22, '1HGBH41JXMN000022'),
(23, '1HGBH41JXMN000023'),
(24, '1HGBH41JXMN000024'),
(25, '1HGBH41JXMN000025'),
(26, '1HGBH41JXMN000026'),
(27, '1HGBH41JXMN000027'),
(28, '1HGBH41JXMN000028'),
(29, '1HGBH41JXMN000029'),
(30, '1HGBH41JXMN000030'),
(31, '1HGBH41JXMN000031'),
(32, '1HGBH41JXMN000032'),
(33, '1HGBH41JXMN000001'),
(34, '1HGBH41JXMN000002'),
(35, '1HGBH41JXMN000003'),
(36, '1HGBH41JXMN000004'),
(37, '1HGBH41JXMN000005'),
(38, '1HGBH41JXMN000006'),
(39, '1HGBH41JXMN000007'),
(40, '1HGBH41JXMN000008'),
(41, '1HGBH41JXMN000009'),
(42, '1HGBH41JXMN000010'),
(43, '1HGBH41JXMN000011'),
(44, '1HGBH41JXMN000012'),
(45, '1HGBH41JXMN000013'),
(46, '1HGBH41JXMN000014'),
(47, '1HGBH41JXMN000015'),
(48, '1HGBH41JXMN000016'),
(49, '1HGBH41JXMN000017'),
(50, '1HGBH41JXMN000018'),
(51, '1HGBH41JXMN000019'),
(52, '1HGBH41JXMN000020'),
(53, '1HGBH41JXMN000021'),
(54, '1HGBH41JXMN000022'),
(55, '1HGBH41JXMN000023'),
(56, '1HGBH41JXMN000024'),
(57, '1HGBH41JXMN000025'),
(58, '1HGBH41JXMN000026'),
(59, '1HGBH41JXMN000027'),
(60, '1HGBH41JXMN000028'),
(61, '1HGBH41JXMN000029'),
(62, '1HGBH41JXMN000030'),
(63, '1HGBH41JXMN000031'),
(64, '1HGBH41JXMN000032');

INSERT INTO inventory_record
  (inventory_record_id, dealer_id, VIN, arrival_date, departure_date)
VALUES
(1, 1, '1HGBH41JXMN000001', '2023-12-20', '2024-01-15'),
(2, 2, '1HGBH41JXMN000002', '2023-12-01', '2024-03-20'),
(3, 3, '1HGBH41JXMN000003', '2024-05-01', '2024-06-10'),
(4, 4, '1HGBH41JXMN000004', '2024-05-15', '2024-07-12'),
(5, 5, '1HGBH41JXMN000005', '2024-01-01', '2024-09-05'),
(6, 5, '1HGBH41JXMN000006', '2024-03-01', '2024-12-18'),
(7, 6, '1HGBH41JXMN000007', '2025-01-10', '2025-02-14'),
(8, 7, '1HGBH41JXMN000008', '2025-02-05', '2025-03-19'),
(9, 8, '1HGBH41JXMN000009', '2025-04-10', '2025-05-22'),
(10, 9, '1HGBH41JXMN000010', '2025-05-15', '2025-06-15'),
(11, 10, '1HGBH41JXMN000011', '2025-06-01', '2025-07-04'),
(12, 1, '1HGBH41JXMN000012', '2025-07-01', '2025-08-09'),
(13, 2, '1HGBH41JXMN000013', '2025-08-01', '2025-09-17'),
(14, 3, '1HGBH41JXMN000014', '2025-09-01', '2025-10-21'),
(15, 5, '1HGBH41JXMN000015', '2025-01-01', '2025-11-11'),
(16, 4, '1HGBH41JXMN000016', '2025-11-01', '2025-12-24'),
(17, 6, '1HGBH41JXMN000017', '2025-12-01', '2026-01-08'),
(18, 7, '1HGBH41JXMN000018', '2026-01-01', '2026-02-14'),
(19, 8, '1HGBH41JXMN000019', '2026-02-01', '2026-03-18'),
(20, 9, '1HGBH41JXMN000020', '2026-02-20', '2026-03-29'),
(21, 10, '1HGBH41JXMN000021', '2026-03-01', '2026-04-05'),
(22, 1, '1HGBH41JXMN000022', '2026-03-15', '2026-04-22'),
(23, 2, '1HGBH41JXMN000023', '2026-04-01', '2026-05-06'),
(24, 3, '1HGBH41JXMN000024', '2026-04-10', '2026-05-20'),
(25, 5, '1HGBH41JXMN000025', '2025-06-01', '2026-05-25'),
(26, 6, '1HGBH41JXMN000026', '2026-04-20', '2026-05-28'),
(27, 7, '1HGBH41JXMN000027', '2024-12-01', '2025-01-25'),
(28, 8, '1HGBH41JXMN000028', '2026-05-01', '2026-05-30'),
(29, 9, '1HGBH41JXMN000029', '2025-06-01', '2025-06-25'),
(30, 10, '1HGBH41JXMN000030', '2026-04-01', '2026-04-28'),
(31, 1, '1HGBH41JXMN000031', '2026-05-20', NULL),
(32, 2, '1HGBH41JXMN000032', '2026-05-22', NULL);

INSERT INTO sale
  (sale_id, VIN, dealer_id, customer_id, sale_date, sale_price, payment_method)
VALUES
(1, '1HGBH41JXMN000001', 1, 1, '2024-01-15', 36500.00, 'loan'),
(2, '1HGBH41JXMN000002', 2, 2, '2024-03-20', 42500.00, 'lease'),
(3, '1HGBH41JXMN000003', 3, 3, '2024-06-10', 28300.00, 'cash'),
(4, '1HGBH41JXMN000004', 4, 4, '2024-07-12', 39750.00, 'loan'),
(5, '1HGBH41JXMN000005', 5, 5, '2024-09-05', 26800.00, 'credit_card'),
(6, '1HGBH41JXMN000006', 5, 6, '2024-12-18', 31800.00, 'loan'),
(7, '1HGBH41JXMN000007', 6, 7, '2025-02-14', 45200.00, 'lease'),
(8, '1HGBH41JXMN000008', 7, 8, '2025-03-19', 41500.00, 'bank_transfer'),
(9, '1HGBH41JXMN000009', 8, 9, '2025-05-22', 33700.00, 'loan'),
(10, '1HGBH41JXMN000010', 9, 10, '2025-06-15', 47250.00, 'lease'),
(11, '1HGBH41JXMN000011', 10, 11, '2025-07-04', 52600.00, 'cash'),
(12, '1HGBH41JXMN000012', 1, 12, '2025-08-09', 58900.00, 'loan'),
(13, '1HGBH41JXMN000013', 2, 13, '2025-09-17', 24500.00, 'credit_card'),
(14, '1HGBH41JXMN000014', 3, 14, '2025-10-21', 48600.00, 'lease'),
(15, '1HGBH41JXMN000015', 5, 15, '2025-11-11', 36800.00, 'loan'),
(16, '1HGBH41JXMN000016', 4, 16, '2025-12-24', 52900.00, 'bank_transfer'),
(17, '1HGBH41JXMN000017', 6, 17, '2026-01-08', 37800.00, 'loan'),
(18, '1HGBH41JXMN000018', 7, 18, '2026-02-14', 61800.00, 'cash'),
(19, '1HGBH41JXMN000019', 8, 19, '2026-03-18', 55800.00, 'loan'),
(20, '1HGBH41JXMN000020', 9, 20, '2026-03-29', 50600.00, 'lease'),
(21, '1HGBH41JXMN000021', 10, 1, '2026-04-05', 42900.00, 'loan'),
(22, '1HGBH41JXMN000022', 1, 2, '2026-04-22', 45900.00, 'lease'),
(23, '1HGBH41JXMN000023', 2, 3, '2026-05-06', 48900.00, 'bank_transfer'),
(24, '1HGBH41JXMN000024', 3, 4, '2026-05-20', 50800.00, 'loan'),
(25, '1HGBH41JXMN000025', 5, 5, '2026-05-25', 42700.00, 'cash'),
(26, '1HGBH41JXMN000026', 6, 6, '2026-05-28', 45600.00, 'loan'),
(27, '1HGBH41JXMN000027', 7, 7, '2025-01-25', 48200.00, 'lease'),
(28, '1HGBH41JXMN000028', 8, 8, '2026-05-30', 49800.00, 'loan'),
(29, '1HGBH41JXMN000029', 9, 9, '2025-06-25', 39400.00, 'bank_transfer'),
(30, '1HGBH41JXMN000030', 10, 10, '2026-04-28', 58600.00, 'cash');

SELECT 'brand' AS table_name, COUNT(*) AS row_count FROM brand
UNION ALL SELECT 'model', COUNT(*) FROM model
UNION ALL SELECT 'manufacturing_plant', COUNT(*) FROM manufacturing_plant
UNION ALL SELECT 'vehicle', COUNT(*) FROM vehicle
UNION ALL SELECT 'part', COUNT(*) FROM part
UNION ALL SELECT 'supplier', COUNT(*) FROM supplier
UNION ALL SELECT 'supplier_plant', COUNT(*) FROM supplier_plant
UNION ALL SELECT 'part_instance', COUNT(*) FROM part_instance
UNION ALL SELECT 'dealer', COUNT(*) FROM dealer
UNION ALL SELECT 'customer', COUNT(*) FROM customer
UNION ALL SELECT 'customer_phone', COUNT(*) FROM customer_phone
UNION ALL SELECT 'model_requires_part', COUNT(*) FROM model_requires_part
UNION ALL SELECT 'supplier_supplies_part', COUNT(*) FROM supplier_supplies_part
UNION ALL SELECT 'vehicle_contains_part_instance', COUNT(*) FROM vehicle_contains_part_instance
UNION ALL SELECT 'inventory_record', COUNT(*) FROM inventory_record
UNION ALL SELECT 'sale', COUNT(*) FROM sale;
