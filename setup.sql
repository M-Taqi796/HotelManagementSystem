
CREATE DATABASE IF NOT EXISTS hotel;
USE hotel;

CREATE TABLE IF NOT EXISTS signup (
    name varchar(200),
    email varchar(200),
    password varchar(50),
    sq varchar(100),
    answer varchar(100),
    status varchar(20)
);

CREATE TABLE IF NOT EXISTS room (
    roomnumber varchar(10),
    roomtype varchar(200),
    bed varchar(200),
    price varchar(50),
    status varchar(20)
);

CREATE TABLE IF NOT EXISTS customer (
    name varchar(200),
    mobile varchar(50),
    email varchar(200),
    gender varchar(50),
    address varchar(500),
    id varchar(50),
    nationality varchar(100),
    date varchar(50),
    roomnumber varchar(10),
    bed varchar(200),
    roomtype varchar(200),
    price varchar(50),
    status varchar(50),
    amount varchar(50),
    outdate varchar(50),
    days varchar(50)
);
