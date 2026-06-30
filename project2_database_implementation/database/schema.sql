DROP DATABASE IF EXISTS auto_company_project2;
CREATE DATABASE auto_company_project2
  DEFAULT CHARACTER SET utf8mb4
  DEFAULT COLLATE utf8mb4_0900_ai_ci;

USE auto_company_project2;

CREATE TABLE brand (
  brand_id INT NOT NULL AUTO_INCREMENT,
  brand_name VARCHAR(80) NOT NULL,
  PRIMARY KEY (brand_id),
  CONSTRAINT uq_brand_name UNIQUE (brand_name)
) ENGINE=InnoDB;

CREATE TABLE model (
  model_id INT NOT NULL AUTO_INCREMENT,
  brand_id INT NOT NULL,
  model_name VARCHAR(100) NOT NULL,
  body_type VARCHAR(40) NOT NULL,
  model_year SMALLINT UNSIGNED NOT NULL,
  model_base_price DECIMAL(12,2) NOT NULL,
  PRIMARY KEY (model_id),
  KEY idx_model_brand (brand_id),
  KEY idx_model_body_type (body_type),
  CONSTRAINT uq_model_brand_name_year UNIQUE (brand_id, model_name, model_year),
  CONSTRAINT fk_model_brand
    FOREIGN KEY (brand_id) REFERENCES brand (brand_id)
    ON UPDATE CASCADE
    ON DELETE RESTRICT,
  CONSTRAINT chk_model_year CHECK (model_year BETWEEN 1980 AND 2100),
  CONSTRAINT chk_model_base_price CHECK (model_base_price >= 0)
) ENGINE=InnoDB;

CREATE TABLE manufacturing_plant (
  manufacturing_plant_id INT NOT NULL AUTO_INCREMENT,
  manufacturing_plant_name VARCHAR(120) NOT NULL,
  city VARCHAR(80) NOT NULL,
  street VARCHAR(160) NOT NULL,
  zip_code VARCHAR(20) NOT NULL,
  PRIMARY KEY (manufacturing_plant_id),
  CONSTRAINT uq_manufacturing_plant_name UNIQUE (manufacturing_plant_name)
) ENGINE=InnoDB;

CREATE TABLE vehicle (
  VIN CHAR(17) NOT NULL,
  model_id INT NOT NULL,
  manufacturing_plant_id INT NOT NULL,
  manufacturing_date DATE NOT NULL,
  current_status VARCHAR(20) NOT NULL DEFAULT 'in_inventory',
  color VARCHAR(40) NOT NULL,
  PRIMARY KEY (VIN),
  KEY idx_vehicle_model (model_id),
  KEY idx_vehicle_manufacturing_plant (manufacturing_plant_id),
  KEY idx_vehicle_manufacturing_date (manufacturing_date),
  KEY idx_vehicle_status (current_status),
  CONSTRAINT fk_vehicle_model
    FOREIGN KEY (model_id) REFERENCES model (model_id)
    ON UPDATE CASCADE
    ON DELETE RESTRICT,
  CONSTRAINT fk_vehicle_manufacturing_plant
    FOREIGN KEY (manufacturing_plant_id)
    REFERENCES manufacturing_plant (manufacturing_plant_id)
    ON UPDATE CASCADE
    ON DELETE RESTRICT,
  CONSTRAINT chk_vehicle_vin_length CHECK (CHAR_LENGTH(VIN) = 17),
  CONSTRAINT chk_vehicle_status
    CHECK (current_status IN ('in_production', 'in_inventory', 'sold', 'retired'))
) ENGINE=InnoDB;

CREATE TABLE part (
  part_id INT NOT NULL AUTO_INCREMENT,
  part_type VARCHAR(60) NOT NULL,
  part_name VARCHAR(120) NOT NULL,
  PRIMARY KEY (part_id),
  KEY idx_part_type (part_type),
  CONSTRAINT uq_part_type_name UNIQUE (part_type, part_name)
) ENGINE=InnoDB;

CREATE TABLE supplier (
  supplier_id INT NOT NULL AUTO_INCREMENT,
  supplier_name VARCHAR(120) NOT NULL,
  contact_info VARCHAR(255) NOT NULL,
  PRIMARY KEY (supplier_id),
  CONSTRAINT uq_supplier_name UNIQUE (supplier_name)
) ENGINE=InnoDB;

CREATE TABLE supplier_plant (
  supplier_plant_id INT NOT NULL AUTO_INCREMENT,
  supplier_id INT NOT NULL,
  supplier_plant_name VARCHAR(120) NOT NULL,
  city VARCHAR(80) NOT NULL,
  street VARCHAR(160) NOT NULL,
  zip_code VARCHAR(20) NOT NULL,
  PRIMARY KEY (supplier_plant_id),
  KEY idx_supplier_plant_supplier (supplier_id),
  CONSTRAINT uq_supplier_plant_name UNIQUE (supplier_id, supplier_plant_name),
  CONSTRAINT fk_supplier_plant_supplier
    FOREIGN KEY (supplier_id) REFERENCES supplier (supplier_id)
    ON UPDATE CASCADE
    ON DELETE RESTRICT
) ENGINE=InnoDB;

CREATE TABLE part_instance (
  part_instance_id INT NOT NULL AUTO_INCREMENT,
  part_id INT NOT NULL,
  supplier_plant_id INT NOT NULL,
  production_date DATE NOT NULL,
  lot_no VARCHAR(60) NOT NULL,
  PRIMARY KEY (part_instance_id),
  KEY idx_part_instance_part (part_id),
  KEY idx_part_instance_supplier_plant (supplier_plant_id),
  KEY idx_part_instance_production_date (production_date),
  KEY idx_part_instance_lot_no (lot_no),
  KEY idx_part_instance_defect_lookup
    (supplier_plant_id, production_date, part_id),
  CONSTRAINT fk_part_instance_part
    FOREIGN KEY (part_id) REFERENCES part (part_id)
    ON UPDATE CASCADE
    ON DELETE RESTRICT,
  CONSTRAINT fk_part_instance_supplier_plant
    FOREIGN KEY (supplier_plant_id) REFERENCES supplier_plant (supplier_plant_id)
    ON UPDATE CASCADE
    ON DELETE RESTRICT
) ENGINE=InnoDB;

CREATE TABLE dealer (
  dealer_id INT NOT NULL AUTO_INCREMENT,
  dealer_name VARCHAR(120) NOT NULL,
  city VARCHAR(80) NOT NULL,
  street VARCHAR(160) NOT NULL,
  zip_code VARCHAR(20) NOT NULL,
  PRIMARY KEY (dealer_id),
  CONSTRAINT uq_dealer_name_city UNIQUE (dealer_name, city)
) ENGINE=InnoDB;

CREATE TABLE customer (
  customer_id INT NOT NULL AUTO_INCREMENT,
  first_name VARCHAR(60) NOT NULL,
  last_name VARCHAR(60) NOT NULL,
  city VARCHAR(80) NOT NULL,
  street VARCHAR(160) NOT NULL,
  zip_code VARCHAR(20) NOT NULL,
  gender VARCHAR(20) NOT NULL,
  annual_income DECIMAL(12,2) NOT NULL,
  PRIMARY KEY (customer_id),
  KEY idx_customer_gender_income (gender, annual_income),
  CONSTRAINT chk_customer_gender
    CHECK (gender IN ('female', 'male', 'nonbinary', 'other', 'unknown')),
  CONSTRAINT chk_customer_annual_income CHECK (annual_income >= 0)
) ENGINE=InnoDB;

CREATE TABLE customer_phone (
  customer_id INT NOT NULL,
  phone_number VARCHAR(30) NOT NULL,
  PRIMARY KEY (customer_id, phone_number),
  CONSTRAINT fk_customer_phone_customer
    FOREIGN KEY (customer_id) REFERENCES customer (customer_id)
    ON UPDATE CASCADE
    ON DELETE CASCADE
) ENGINE=InnoDB;

CREATE TABLE sale (
  sale_id INT NOT NULL AUTO_INCREMENT,
  VIN CHAR(17) NOT NULL,
  dealer_id INT NOT NULL,
  customer_id INT NOT NULL,
  sale_date DATE NOT NULL,
  sale_price DECIMAL(12,2) NOT NULL,
  payment_method VARCHAR(30) NOT NULL,
  PRIMARY KEY (sale_id),
  KEY idx_sale_date (sale_date),
  KEY idx_sale_dealer_date (dealer_id, sale_date),
  KEY idx_sale_customer_date (customer_id, sale_date),
  CONSTRAINT uq_sale_vin UNIQUE (VIN),
  CONSTRAINT fk_sale_vehicle
    FOREIGN KEY (VIN) REFERENCES vehicle (VIN)
    ON UPDATE CASCADE
    ON DELETE RESTRICT,
  CONSTRAINT fk_sale_dealer
    FOREIGN KEY (dealer_id) REFERENCES dealer (dealer_id)
    ON UPDATE CASCADE
    ON DELETE RESTRICT,
  CONSTRAINT fk_sale_customer
    FOREIGN KEY (customer_id) REFERENCES customer (customer_id)
    ON UPDATE CASCADE
    ON DELETE RESTRICT,
  CONSTRAINT chk_sale_price CHECK (sale_price >= 0),
  CONSTRAINT chk_sale_payment_method
    CHECK (payment_method IN ('cash', 'loan', 'lease', 'credit_card', 'bank_transfer'))
) ENGINE=InnoDB;

CREATE TABLE inventory_record (
  inventory_record_id INT NOT NULL AUTO_INCREMENT,
  dealer_id INT NOT NULL,
  VIN CHAR(17) NOT NULL,
  arrival_date DATE NOT NULL,
  departure_date DATE NULL,
  PRIMARY KEY (inventory_record_id),
  KEY idx_inventory_dealer (dealer_id),
  KEY idx_inventory_vehicle (VIN),
  KEY idx_inventory_dates (arrival_date, departure_date),
  KEY idx_inventory_efficiency (dealer_id, arrival_date, departure_date),
  CONSTRAINT fk_inventory_record_dealer
    FOREIGN KEY (dealer_id) REFERENCES dealer (dealer_id)
    ON UPDATE CASCADE
    ON DELETE RESTRICT,
  CONSTRAINT fk_inventory_record_vehicle
    FOREIGN KEY (VIN) REFERENCES vehicle (VIN)
    ON UPDATE CASCADE
    ON DELETE RESTRICT,
  CONSTRAINT chk_inventory_date_order
    CHECK (departure_date IS NULL OR departure_date >= arrival_date)
) ENGINE=InnoDB;

CREATE TABLE model_requires_part (
  model_id INT NOT NULL,
  part_id INT NOT NULL,
  PRIMARY KEY (model_id, part_id),
  KEY idx_model_requires_part_part (part_id),
  CONSTRAINT fk_model_requires_part_model
    FOREIGN KEY (model_id) REFERENCES model (model_id)
    ON UPDATE CASCADE
    ON DELETE CASCADE,
  CONSTRAINT fk_model_requires_part_part
    FOREIGN KEY (part_id) REFERENCES part (part_id)
    ON UPDATE CASCADE
    ON DELETE RESTRICT
) ENGINE=InnoDB;

CREATE TABLE supplier_supplies_part (
  supplier_id INT NOT NULL,
  part_id INT NOT NULL,
  PRIMARY KEY (supplier_id, part_id),
  KEY idx_supplier_supplies_part_part (part_id),
  CONSTRAINT fk_supplier_supplies_part_supplier
    FOREIGN KEY (supplier_id) REFERENCES supplier (supplier_id)
    ON UPDATE CASCADE
    ON DELETE CASCADE,
  CONSTRAINT fk_supplier_supplies_part_part
    FOREIGN KEY (part_id) REFERENCES part (part_id)
    ON UPDATE CASCADE
    ON DELETE RESTRICT
) ENGINE=InnoDB;

CREATE TABLE vehicle_contains_part_instance (
  part_instance_id INT NOT NULL,
  VIN CHAR(17) NOT NULL,
  PRIMARY KEY (part_instance_id),
  KEY idx_vehicle_contains_part_instance_vin (VIN),
  CONSTRAINT fk_vehicle_contains_part_instance_part_instance
    FOREIGN KEY (part_instance_id)
    REFERENCES part_instance (part_instance_id)
    ON UPDATE CASCADE
    ON DELETE RESTRICT,
  CONSTRAINT fk_vehicle_contains_part_instance_vehicle
    FOREIGN KEY (VIN) REFERENCES vehicle (VIN)
    ON UPDATE CASCADE
    ON DELETE RESTRICT
) ENGINE=InnoDB;

DELIMITER $$

CREATE TRIGGER trg_sale_before_insert_validate
BEFORE INSERT ON sale
FOR EACH ROW
BEGIN
  DECLARE v_manufacturing_date DATE;

  SELECT manufacturing_date
    INTO v_manufacturing_date
    FROM vehicle
   WHERE VIN = NEW.VIN;

  IF NEW.sale_date < v_manufacturing_date THEN
    SIGNAL SQLSTATE '45000'
      SET MESSAGE_TEXT = 'sale_date cannot be earlier than the vehicle manufacturing_date';
  END IF;
END$$

CREATE TRIGGER trg_sale_before_update_validate
BEFORE UPDATE ON sale
FOR EACH ROW
BEGIN
  DECLARE v_manufacturing_date DATE;

  SELECT manufacturing_date
    INTO v_manufacturing_date
    FROM vehicle
   WHERE VIN = NEW.VIN;

  IF NEW.sale_date < v_manufacturing_date THEN
    SIGNAL SQLSTATE '45000'
      SET MESSAGE_TEXT = 'sale_date cannot be earlier than the vehicle manufacturing_date';
  END IF;
END$$

CREATE TRIGGER trg_sale_after_insert_mark_vehicle_sold
AFTER INSERT ON sale
FOR EACH ROW
BEGIN
  UPDATE vehicle
     SET current_status = 'sold'
   WHERE VIN = NEW.VIN;
END$$

CREATE TRIGGER trg_inventory_record_before_insert_validate
BEFORE INSERT ON inventory_record
FOR EACH ROW
BEGIN
  DECLARE v_manufacturing_date DATE;

  SELECT manufacturing_date
    INTO v_manufacturing_date
    FROM vehicle
   WHERE VIN = NEW.VIN;

  IF NEW.arrival_date < v_manufacturing_date THEN
    SIGNAL SQLSTATE '45000'
      SET MESSAGE_TEXT = 'arrival_date cannot be earlier than the vehicle manufacturing_date';
  END IF;
END$$

CREATE TRIGGER trg_inventory_record_before_update_validate
BEFORE UPDATE ON inventory_record
FOR EACH ROW
BEGIN
  DECLARE v_manufacturing_date DATE;

  SELECT manufacturing_date
    INTO v_manufacturing_date
    FROM vehicle
   WHERE VIN = NEW.VIN;

  IF NEW.arrival_date < v_manufacturing_date THEN
    SIGNAL SQLSTATE '45000'
      SET MESSAGE_TEXT = 'arrival_date cannot be earlier than the vehicle manufacturing_date';
  END IF;
END$$

DELIMITER ;
