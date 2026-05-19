CREATE DATABASE asset_tracer;

use asset_tracer;

CREATE TABLE department (
    department_id INT AUTO_INCREMENT,
    department_name VARCHAR(100) NOT NULL,
    manager_name VARCHAR(100) NOT NULL,
    manager_phone VARCHAR(20),
    PRIMARY KEY (department_id)
);

CREATE TABLE branch (
    branch_id INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
    branch_name VARCHAR(100) NOT NULL,
    location_address VARCHAR(200) NOT NULL,
    county VARCHAR(100) NOT NULL
);

CREATE TABLE staff (
    staff_id INT AUTO_INCREMENT PRIMARY KEY,
    staff_full_name VARCHAR(100) NOT NULL,
    phone_number VARCHAR(20) NOT NULL,
    email VARCHAR(100) NOT NULL,
    department_id INT,
    branch_id INT,
    CONSTRAINT fk_staff_department FOREIGN KEY (department_id) REFERENCES department (department_id) ON DELETE SET NULL ON UPDATE CASCADE,
    CONSTRAINT fk_staff_branch FOREIGN KEY (branch_id) REFERENCES branch (branch_id) ON DELETE SET NULL ON UPDATE CASCADE
);

CREATE TABLE asset (
    asset_id INT AUTO_INCREMENT PRIMARY KEY,
    serial_number VARCHAR(100) NOT NULL,
    asset_name VARCHAR(100) NOT NULL,
    asset_type VARCHAR(50) NOT NULL,
    status ENUM(
        'IN USE',
        'IN REPAIR',
        'FAULTY',
        'DECOMMISSIONED'
    ) DEFAULT 'IN USE',
    staff_id INT,
    branch_id INT,
    CONSTRAINT fk_asset_staff FOREIGN KEY (staff_id) REFERENCES staff (staff_id) ON DELETE SET NULL ON UPDATE CASCADE,
    CONSTRAINT fk_asset_branch FOREIGN KEY (branch_id) REFERENCES branch (branch_id) ON DELETE SET NULL ON UPDATE CASCADE
);

CREATE TABLE asset_maintenance (
    maintenance_id INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
    asset_id INT,
    date_serviced DATE NOT NULL,
    description TEXT NOT NULL,
    maintenance_report TEXT NOT NULL,
    CONSTRAINT fk_maintenance_asset FOREIGN KEY (asset_id) REFERENCES asset (asset_id) ON DELETE CASCADE ON UPDATE CASCADE
);