CREATE TABLE brands (
    brand_id INT AUTO_INCREMENT PRIMARY KEY,
    brand_name VARCHAR(50) NOT NULL UNIQUE
);

CREATE TABLE laptops (
    laptop_id INT AUTO_INCREMENT PRIMARY KEY,
    model_name VARCHAR(100) NOT NULL,
    brand_id INT NOT NULL,
    processor VARCHAR(100) NOT NULL,
    ram_gb INT NOT NULL CHECK (ram_gb > 0),
    storage_gb INT NOT NULL CHECK (storage_gb > 0),
    storage_type ENUM('SSD', 'HDD') NOT NULL,
    base_price DECIMAL(10,2) NOT NULL CHECK (base_price >= 0),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    CONSTRAINT fk_laptop_brand
        FOREIGN KEY (brand_id) REFERENCES brands(brand_id),
    INDEX idx_brand_id (brand_id)
);

CREATE TABLE customers (
    customer_id INT AUTO_INCREMENT PRIMARY KEY,
    customer_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE,
    phone VARCHAR(20),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE sales (
    sale_id INT AUTO_INCREMENT PRIMARY KEY,
    customer_id INT NOT NULL,
    sale_datetime DATETIME NOT NULL,
    total_amount DECIMAL(10,2) NOT NULL CHECK (total_amount >= 0),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_sale_customer
        FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
    INDEX idx_sale_datetime (sale_datetime)
);

CREATE TABLE sale_items (
    sale_item_id INT AUTO_INCREMENT PRIMARY KEY,
    sale_id INT NOT NULL,
    laptop_id INT NOT NULL,
    quantity INT NOT NULL CHECK (quantity > 0),
    unit_price DECIMAL(10,2) NOT NULL CHECK (unit_price >= 0),
    CONSTRAINT fk_sale_item_sale
        FOREIGN KEY (sale_id) REFERENCES sales(sale_id),
    CONSTRAINT fk_sale_item_laptop
        FOREIGN KEY (laptop_id) REFERENCES laptops(laptop_id),
    INDEX idx_sale_id (sale_id),
    INDEX idx_laptop_id (laptop_id)
);

CREATE TABLE warranties (
    warranty_id INT AUTO_INCREMENT PRIMARY KEY,
    sale_item_id INT NOT NULL,
    warranty_period_months INT NOT NULL CHECK (warranty_period_months > 0),
    warranty_start_date DATE NOT NULL,
    warranty_end_date DATE NOT NULL,
    CONSTRAINT fk_warranty_sale_item
        FOREIGN KEY (sale_item_id) REFERENCES sale_items(sale_item_id),
    INDEX idx_warranty_end_date (warranty_end_date)
);

CREATE TABLE payments (
    payment_id INT AUTO_INCREMENT PRIMARY KEY,
    sale_id INT NOT NULL,
    payment_method ENUM('CARD', 'EMI', 'CASH', 'UPI', 'NET_BANKING') NOT NULL UNIQUE,
    amount DECIMAL(10,2) NOT NULL CHECK (amount >= 0),
    payment_date DATETIME NOT NULL,
    transaction_reference VARCHAR(100),
    CONSTRAINT fk_payment_sale
        FOREIGN KEY (sale_id) REFERENCES sales(sale_id),
    INDEX idx_payment_date (payment_date)
);
