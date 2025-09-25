USE northwind;


CREATE TABLE Products (
    productID INT PRIMARY KEY,
    productName VARCHAR(100),
    supplierID INT,
    categoryID INT,
    quantityPerUnit VARCHAR(50),
    unitPrice DECIMAL(10,2),
    unitsInStock INT,
    unitsOnOrder INT,
    reorderLevel INT,
    discontinued TINYINT
);


CREATE TABLE Orders (
    orderID INT PRIMARY KEY,
    customerID VARCHAR(10),
    employeeID INT,
    orderDate VARCHAR(20),
    requiredDate VARCHAR(20),
    shippedDate VARCHAR(20),
    shipVia INT,
    freight DECIMAL(10,2),
    shipName VARCHAR(100),
    shipAddress VARCHAR(150),
    shipCity VARCHAR(50),
    shipRegion VARCHAR(50),
    shipPostalCode VARCHAR(20),
    shipCountry VARCHAR(50)
);


CREATE TABLE OrderDetails (
    orderID INT,
    productID INT,
    unitPrice DECIMAL(10,2),
    quantity INT,
    discount DECIMAL(3,2),
    PRIMARY KEY (orderID, productID),
    FOREIGN KEY (orderID) REFERENCES Orders(orderID),
    FOREIGN KEY (productID) REFERENCES Products(productID)
);
