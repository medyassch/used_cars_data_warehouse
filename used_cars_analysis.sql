create database cars_dtwh;
use cars_dtwh;

CREATE TABLE IF NOT EXISTS Dim_Car (
    id_car int auto_increment PRIMARY KEY,
    make VARCHAR(100),
    model VARCHAR(100),
    Color varchar(100),
    interior VARCHAR(30),
    transmission VARCHAR(20)
);

CREATE TABLE IF NOT EXISTS Dim_Seller (
    id_seller int auto_increment PRIMARY KEY,
    seller VARCHAR(100)
);


CREATE TABLE IF NOT EXISTS Dim_Localion (
    id_Location int auto_increment PRIMARY KEY,
    state VARCHAR(100)
);

CREATE TABLE IF NOT EXISTS Fact_Car_Sales (
    id_sales int auto_increment PRIMARY KEY,
    id_Location int,
    DateSale varchar(100),
    id_seller int,
    id_car int,
    sellingprice decimal,
    odometer decimal,
    mmr decimal,
    
    CONSTRAINT `fk_car`
    FOREIGN KEY (`id_car`)
    REFERENCES `Dim_Car` (`id_car`),
    
    CONSTRAINT `fk_location`
    FOREIGN KEY (`id_Location`)
    REFERENCES `Dim_Localion` (`id_Location`),
    
    CONSTRAINT `fk_siller`
    FOREIGN KEY (`id_seller`)
    REFERENCES `Dim_Seller` (`id_seller`)
);
