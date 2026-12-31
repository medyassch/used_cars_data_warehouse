CREATE DATABASE IF NOT EXISTS cars_dtwh;
USE cars_dtwh;

-- 1. Car Dimension
CREATE TABLE IF NOT EXISTS Dim_Car (
    id_car INT AUTO_INCREMENT PRIMARY KEY,
    make VARCHAR(100),
    model VARCHAR(100),
    Color VARCHAR(100),
    interior VARCHAR(30),
    transmission VARCHAR(20)
);

-- 2. Seller Dimension
CREATE TABLE IF NOT EXISTS Dim_Seller (
    id_seller INT AUTO_INCREMENT PRIMARY KEY,
    seller VARCHAR(100)
);

-- 3. Location Dimension
CREATE TABLE IF NOT EXISTS Dim_Location (
    id_Location INT AUTO_INCREMENT PRIMARY KEY,
    state VARCHAR(100)
);

-- 4. Sales Fact Table
CREATE TABLE IF NOT EXISTS Fact_Car_Sales (
    id_sales INT AUTO_INCREMENT PRIMARY KEY,
    id_Location INT,
    DateSale DATETIME,
    id_seller INT,
    id_car INT,
    sellingprice DECIMAL(10,2),
    odometer DECIMAL(12,2),
    mmr DECIMAL(10,2),

    CONSTRAINT fk_car
        FOREIGN KEY (id_car)
        REFERENCES Dim_Car(id_car),

    CONSTRAINT fk_location
        FOREIGN KEY (id_Location)
        REFERENCES Dim_Location(id_Location),

    CONSTRAINT fk_seller
        FOREIGN KEY (id_seller)
        REFERENCES Dim_Seller(id_seller)
);
