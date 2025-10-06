---- Drop tables if they exist to ensure a clean slate
--DROP TABLE SaleItem;
--DROP TABLE Inventory;
--DROP TABLE Supply;
--DROP TABLE Sales;
--DROP TABLE Customers;
--DROP TABLE Stores;
--DROP TABLE Products;
--DROP TABLE Vendors;
--DROP TABLE ProductTypes;
--DROP TABLE Brands;
--
---- Create Brands table
--CREATE TABLE Brands (
--    BrandID NUMBER PRIMARY KEY,
--    BrandName VARCHAR2(100) NOT NULL
--);
--
---- Create ProductTypes table with self-referencing key for hierarchy
--CREATE TABLE ProductTypes (
--    ProductTypeID NUMBER PRIMARY KEY,
--    TypeName VARCHAR2(100) NOT NULL,
--    ParentTypeID NUMBER,
--    CONSTRAINT fk_parent_type FOREIGN KEY (ParentTypeID) REFERENCES ProductTypes(ProductTypeID)
--);
--
---- Create Vendors table
--CREATE TABLE Vendors (
--    VendorID NUMBER PRIMARY KEY,
--    VendorName VARCHAR2(150) NOT NULL,
--    ContactInfo VARCHAR2(255)
--);
--
---- Create Products table, which depends on Brands and ProductTypes
--CREATE TABLE Products (
--    UPC VARCHAR2(20) PRIMARY KEY,
--    ProductName VARCHAR2(150) NOT NULL,
--    Description VARCHAR2(500),
--    BrandID NUMBER,
--    ProductTypeID NUMBER,
--    CONSTRAINT fk_brand FOREIGN KEY (BrandID) REFERENCES Brands(BrandID),
--    CONSTRAINT fk_product_type FOREIGN KEY (ProductTypeID) REFERENCES ProductTypes(ProductTypeID)
--);
--
---- Create Stores table
--CREATE TABLE Stores (
--    StoreID NUMBER PRIMARY KEY,
--    StoreAddress VARCHAR2(255) NOT NULL,
--    City VARCHAR2(100),
--    State VARCHAR2(50)
--);
--
---- Create Customers table
--CREATE TABLE Customers (
--    CustomerID NUMBER PRIMARY KEY,
--    FirstName VARCHAR2(100) NOT NULL,
--    LastName VARCHAR2(100) NOT NULL,
--    Phone VARCHAR2(20)
--);
--
---- Create Sales table, which depends on Customers and Stores
--CREATE TABLE Sales (
--    SaleID NUMBER PRIMARY KEY,
--    SaleDate DATE DEFAULT SYSDATE,
--    TotalAmount NUMBER(10, 2) CHECK (TotalAmount >= 0),
--    CustomerID NUMBER, -- Can be NULL for anonymous shoppers
--    StoreID NUMBER NOT NULL,
--    CONSTRAINT fk_customer FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID),
--    CONSTRAINT fk_store FOREIGN KEY (StoreID) REFERENCES Stores(StoreID)
--);
--
---- Create Inventory junction table (Many-to-Many between Stores and Products)
--CREATE TABLE Inventory (
--    StoreID NUMBER,
--    UPC VARCHAR2(20),
--    QuantityInStock NUMBER DEFAULT 0 CHECK (QuantityInStock >= 0),
--    CONSTRAINT pk_inventory PRIMARY KEY (StoreID, UPC),
--    CONSTRAINT fk_inv_store FOREIGN KEY (StoreID) REFERENCES Stores(StoreID),
--    CONSTRAINT fk_inv_product FOREIGN KEY (UPC) REFERENCES Products(UPC)
--);
--
---- Create SaleItem junction table (Many-to-Many between Sales and Products)
--CREATE TABLE SaleItem (
--    SaleID NUMBER,
--    UPC VARCHAR2(20),
--    Quantity NUMBER NOT NULL CHECK (Quantity > 0),
--    PriceAtTimeOfSale NUMBER(10, 2) NOT NULL CHECK (PriceAtTimeOfSale >= 0),
--    CONSTRAINT pk_saleitem PRIMARY KEY (SaleID, UPC),
--    CONSTRAINT fk_si_sale FOREIGN KEY (SaleID) REFERENCES Sales(SaleID),
--    CONSTRAINT fk_si_product FOREIGN KEY (UPC) REFERENCES Products(UPC)
--);
--
---- Create Supply junction table (Many-to-Many between Vendors and Products)
--CREATE TABLE Supply (
--    VendorID NUMBER,
--    UPC VARCHAR2(20),
--    CONSTRAINT pk_supply PRIMARY KEY (VendorID, UPC),
--    CONSTRAINT fk_sup_vendor FOREIGN KEY (VendorID) REFERENCES Vendors(VendorID),
--    CONSTRAINT fk_sup_product FOREIGN KEY (UPC) REFERENCES Products(UPC)
--);

-- Clear existing data to prevent primary key conflicts if run multiple times
DELETE FROM SaleItem;
DELETE FROM Inventory;
DELETE FROM Supply;
DELETE FROM Sales;
DELETE FROM Customers;
DELETE FROM Stores;
DELETE FROM Products;
DELETE FROM Vendors;
DELETE FROM ProductTypes;
DELETE FROM Brands;

-- 1. Populate Brands
INSERT ALL
    INTO Brands (BrandID, BrandName) VALUES (1, 'Coca-Cola')
    INTO Brands (BrandID, BrandName) VALUES (2, 'PepsiCo')
    INTO Brands (BrandID, BrandName) VALUES (3, 'Frito-Lay')
    INTO Brands (BrandID, BrandName) VALUES (4, 'Amul')
    INTO Brands (BrandID, BrandName) VALUES (5, 'Britannia')
SELECT * FROM dual;

-- 2. Populate ProductTypes (with hierarchy)
INSERT ALL
    INTO ProductTypes (ProductTypeID, TypeName, ParentTypeID) VALUES (100, 'Food', NULL)
    INTO ProductTypes (ProductTypeID, TypeName, ParentTypeID) VALUES (101, 'Beverage', 100)
    INTO ProductTypes (ProductTypeID, TypeName, ParentTypeID) VALUES (102, 'Snack', 100)
    INTO ProductTypes (ProductTypeID, TypeName, ParentTypeID) VALUES (103, 'Dairy', 100)
    INTO ProductTypes (ProductTypeID, TypeName, ParentTypeID) VALUES (104, 'Bakery', 100)
    INTO ProductTypes (ProductTypeID, TypeName, ParentTypeID) VALUES (201, 'Soda', 101)
    INTO ProductTypes (ProductTypeID, TypeName, ParentTypeID) VALUES (202, 'Juice', 101)
    INTO ProductTypes (ProductTypeID, TypeName, ParentTypeID) VALUES (301, 'Chips', 102)
    INTO ProductTypes (ProductTypeID, TypeName, ParentTypeID) VALUES (302, 'Cookies', 102)
SELECT * FROM dual;

-- 3. Populate Vendors
INSERT ALL
    INTO Vendors (VendorID, VendorName, ContactInfo) VALUES (10, 'Global Beverages Inc.', 'sales@globalbev.com')
    INTO Vendors (VendorID, VendorName, ContactInfo) VALUES (20, 'Snack Masters LLC', 'orders@snackmasters.com')
    INTO Vendors (VendorID, VendorName, ContactInfo) VALUES (30, 'Fresh Dairy Distributors', 'contact@freshdairy.com')
SELECT * FROM dual;

-- 4. Populate Stores
INSERT ALL
    INTO Stores (StoreID, StoreAddress, City, State) VALUES (1, '123 Park Street', 'Kolkata', 'West Bengal')
    INTO Stores (StoreID, StoreAddress, City, State) VALUES (2, '456 MG Road', 'Bengaluru', 'Karnataka')
    INTO Stores (StoreID, StoreAddress, City, State) VALUES (3, '789 Marine Drive', 'Mumbai', 'Maharashtra')
SELECT * FROM dual;

-- 5. Populate Customers
INSERT ALL
    INTO Customers (CustomerID, FirstName, LastName, Phone) VALUES (1001, 'Rahul', 'Kumar', '9876543210')
    INTO Customers (CustomerID, FirstName, LastName, Phone) VALUES (1002, 'Priya', 'Sharma', '9876543211')
    INTO Customers (CustomerID, FirstName, LastName, Phone) VALUES (1003, 'Amit', 'Singh', '9876543212')
SELECT * FROM dual;

-- 6. Populate Products
INSERT ALL
    INTO Products (UPC, ProductName, Description, BrandID, ProductTypeID) VALUES ('890123456001', 'Coca-Cola Classic 500ml', 'Classic cola flavor', 1, 201)
    INTO Products (UPC, ProductName, Description, BrandID, ProductTypeID) VALUES ('890123456002', 'Pepsi 500ml', 'Bold cola flavor', 2, 201)
    INTO Products (UPC, ProductName, Description, BrandID, ProductTypeID) VALUES ('890123456003', 'Lay''s Classic Chips', 'Salted potato chips', 3, 301)
    INTO Products (UPC, ProductName, Description, BrandID, ProductTypeID) VALUES ('890123456004', 'Amul Taaza Toned Milk 1L', 'Pasteurised toned milk', 4, 103)
    INTO Products (UPC, ProductName, Description, BrandID, ProductTypeID) VALUES ('890123456005', 'Britannia Good Day Cookies', 'Cashew cookies', 5, 302)
    INTO Products (UPC, ProductName, Description, BrandID, ProductTypeID) VALUES ('890123456006', 'Tropicana Orange Juice 1L', '100% Orange Juice', 2, 202)
SELECT * FROM dual;

-- 7. Populate Supply (Link Vendors to Products)
INSERT ALL
    INTO Supply (VendorID, UPC) VALUES (10, '890123456001')
    INTO Supply (VendorID, UPC) VALUES (10, '890123456002')
    INTO Supply (VendorID, UPC) VALUES (20, '890123456003')
    INTO Supply (VendorID, UPC) VALUES (30, '890123456004')
    INTO Supply (VendorID, UPC) VALUES (20, '890123456005')
    INTO Supply (VendorID, UPC) VALUES (10, '890123456006')
SELECT * FROM dual;

-- 8. Populate Inventory (Stock products in stores)
INSERT ALL
    -- Store 1 (Kolkata)
    INTO Inventory (StoreID, UPC, QuantityInStock) VALUES (1, '890123456001', 150) -- Coke
    INTO Inventory (StoreID, UPC, QuantityInStock) VALUES (1, '890123456002', 100) -- Pepsi
    INTO Inventory (StoreID, UPC, QuantityInStock) VALUES (1, '890123456003', 200) -- Lays
    INTO Inventory (StoreID, UPC, QuantityInStock) VALUES (1, '890123456004', 80)  -- Milk
    INTO Inventory (StoreID, UPC, QuantityInStock) VALUES (1, '890123456005', 120) -- Cookies
    -- Store 2 (Bengaluru)
    INTO Inventory (StoreID, UPC, QuantityInStock) VALUES (2, '890123456001', 110) -- Coke
    INTO Inventory (StoreID, UPC, QuantityInStock) VALUES (2, '890123456002', 160) -- Pepsi (more than Coke)
    INTO Inventory (StoreID, UPC, QuantityInStock) VALUES (2, '890123456003', 180) -- Lays
    INTO Inventory (StoreID, UPC, QuantityInStock) VALUES (2, '890123456004', 90)  -- Milk
    INTO Inventory (StoreID, UPC, QuantityInStock) VALUES (2, '890123456006', 70)  -- Juice
SELECT * FROM dual;

-- 9. Populate Sales (Create some transactions)
INSERT ALL
    -- Sale 1 by Customer 1001 at Store 1
    INTO Sales (SaleID, SaleDate, TotalAmount, CustomerID, StoreID) VALUES (101, TO_DATE('2025-09-15', 'YYYY-MM-DD'), 115.00, 1001, 1)
    -- Sale 2 by Customer 1002 at Store 2 (milk purchase)
    INTO Sales (SaleID, SaleDate, TotalAmount, CustomerID, StoreID) VALUES (102, TO_DATE('2025-09-20', 'YYYY-MM-DD'), 130.00, 1002, 2)
    -- Sale 3 by anonymous customer at Store 1
    INTO Sales (SaleID, SaleDate, TotalAmount, CustomerID, StoreID) VALUES (103, TO_DATE('2025-10-01', 'YYYY-MM-DD'), 40.00, NULL, 1)
    -- Sale 4 by Customer 1001 at Store 2
    INTO Sales (SaleID, SaleDate, TotalAmount, CustomerID, StoreID) VALUES (104, TO_DATE('2025-10-02', 'YYYY-MM-DD'), 70.00, 1001, 2)
SELECT * FROM dual;

-- 10. Populate SaleItem (Add items to the sales "market baskets")
INSERT ALL
    -- Items for Sale 101
    INTO SaleItem (SaleID, UPC, Quantity, PriceAtTimeOfSale) VALUES (101, '890123456001', 2, 40.00) -- 2 Cokes
    INTO SaleItem (SaleID, UPC, Quantity, PriceAtTimeOfSale) VALUES (101, '890123456003', 1, 35.00) -- 1 Lays
    -- Items for Sale 102 (Customer buys Milk + other items)
    INTO SaleItem (SaleID, UPC, Quantity, PriceAtTimeOfSale) VALUES (102, '890123456004', 1, 60.00) -- 1 Milk
    INTO SaleItem (SaleID, UPC, Quantity, PriceAtTimeOfSale) VALUES (102, '890123456002', 1, 40.00) -- 1 Pepsi
    INTO SaleItem (SaleID, UPC, Quantity, PriceAtTimeOfSale) VALUES (102, '890123456005', 1, 30.00) -- 1 Cookies
    -- Items for Sale 103
    INTO SaleItem (SaleID, UPC, Quantity, PriceAtTimeOfSale) VALUES (103, '890123456002', 1, 40.00) -- 1 Pepsi
    -- Items for Sale 104
    INTO SaleItem (SaleID, UPC, Quantity, PriceAtTimeOfSale) VALUES (104, '890123456002', 1, 40.00) -- 1 Pepsi
    INTO SaleItem (SaleID, UPC, Quantity, PriceAtTimeOfSale) VALUES (104, '890123456003', 1, 30.00) -- 1 Lays (cheaper price)
SELECT * FROM dual;

COMMIT;
