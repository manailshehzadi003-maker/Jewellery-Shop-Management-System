CREATE DATABASE JewelleryShopDB;
USE JewelleryShopDB;
-- 1. USERS Table
CREATE TABLE USERS (
    UserID INT PRIMARY KEY,
    Username VARCHAR(50) NOT NULL,
    Password VARCHAR(50) NOT NULL,
    Role VARCHAR(20) NOT NULL -- Admin / Staff
);
ALTER TABLE USERS
    ADD CONSTRAINT UQ_USERS_Username UNIQUE (Username);
-- ==========================================
-- 1. USERS TABLE DATA (20 Records)
-- ==========================================
INSERT INTO USERS VALUES (1, 'admin_fatima', '1234', 'Admin');
INSERT INTO USERS VALUES (2, 'staff_manail', 'abcd', 'Staff');
INSERT INTO USERS VALUES (3, 'manager_ali', 'mng123', 'Manager');
INSERT INTO USERS VALUES (4, 'cashier_zain', 'csh456', 'Cashier');
INSERT INTO USERS VALUES (5, 'staff_sara', 'sara789', 'Staff');
INSERT INTO USERS VALUES (6, 'staff_bilal', 'bilal321', 'Staff');
INSERT INTO USERS VALUES (7, 'cashier_ahmed', 'ahmed654', 'Cashier');
INSERT INTO USERS VALUES (8, 'manager_ayesha', 'ayesha987', 'Manager');
INSERT INTO USERS VALUES (9, 'staff_hassan', 'hassan111', 'Staff');
INSERT INTO USERS VALUES (10, 'staff_hira', 'hira222', 'Staff');
INSERT INTO USERS VALUES (11, 'cashier_usman', 'usman333', 'Cashier');
INSERT INTO USERS VALUES (12, 'staff_nimra', 'nimra444', 'Staff');
INSERT INTO USERS VALUES (13, 'staff_hamza', 'hamza555', 'Staff');
INSERT INTO USERS VALUES (14, 'manager_zoya', 'zoya666', 'Manager');
INSERT INTO USERS VALUES (15, 'staff_fahad', 'fahad777', 'Staff');
INSERT INTO USERS VALUES (16, 'staff_rehan', 'rehan888', 'Staff');
INSERT INTO USERS VALUES (17, 'cashier_sana', 'sana999', 'Cashier');
INSERT INTO USERS VALUES (18, 'manager_saad', 'saad101', 'Manager');
INSERT INTO USERS VALUES (19, 'staff_amna', 'amna202', 'Staff');
INSERT INTO USERS VALUES (20, 'staff_junaid', 'junaid303', 'Staff');
select * from USERS

--2. CUSTOMER Table
CREATE TABLE CUSTOMER (
    CustomerID INT PRIMARY KEY,
    CustomerName VARCHAR(100) NOT NULL,
    Phone VARCHAR(20),
    Email VARCHAR(100),
    Address VARCHAR(255)    
);
ALTER TABLE CUSTOMER
    ADD CONSTRAINT CHK_Customer_Email CHECK (Email IS NULL OR Email LIKE '%_@_%._%');

ALTER TABLE CUSTOMER
    ADD CONSTRAINT CHK_Customer_Phone CHECK (Phone IS NULL OR LEN(LTRIM(RTRIM(Phone))) >= 7);
-- ==========================================
-- 2. CUSTOMER TABLE DATA (20 Records)
-- ==========================================
INSERT INTO CUSTOMER VALUES (1, 'Ayesha Khan', '0300-1234567', 'ayesha@email.com', 'Rawalpindi');
INSERT INTO CUSTOMER VALUES (2, 'Zainab Ali', '0333-9876543', 'zainab@email.com', 'Islamabad');
INSERT INTO CUSTOMER VALUES (3, 'Bilal Ahmed', '0312-4567891', 'bilal@email.com', 'Lahore');
INSERT INTO CUSTOMER VALUES (4, 'Sana Mir', '0321-7894561', 'sana@email.com', 'Karachi');
INSERT INTO CUSTOMER VALUES (5, 'Usman Tariq', '0302-3216549', 'usman@email.com', 'Peshawar');
INSERT INTO CUSTOMER VALUES (6, 'Hira Mani', '0345-6541230', 'hira@email.com', 'Faisalabad');
INSERT INTO CUSTOMER VALUES (7, 'Hamza Ali', '0301-1122334', 'hamza@email.com', 'Multan');
INSERT INTO CUSTOMER VALUES (8, 'Zoya Nasir', '0334-5566778', 'zoya@email.com', 'Quetta');
INSERT INTO CUSTOMER VALUES (9, 'Fahad Mustafa', '0315-9988776', 'fahad@email.com', 'Rawalpindi');
INSERT INTO CUSTOMER VALUES (10, 'Mahira Khan', '0322-4433221', 'mahira@email.com', 'Islamabad');
INSERT INTO CUSTOMER VALUES (11, 'Fawad Khan', '0303-6677889', 'fawad@email.com', 'Lahore');
INSERT INTO CUSTOMER VALUES (12, 'Sajal Aly', '0313-1133557', 'sajal@email.com', 'Karachi');
INSERT INTO CUSTOMER VALUES (13, 'Ahad Raza', '0304-2244668', 'ahad@email.com', 'Sialkot');
INSERT INTO CUSTOMER VALUES (14, 'Yumna Zaidi', '0323-3355779', 'yumna@email.com', 'Gujranwala');
INSERT INTO CUSTOMER VALUES (15, 'Danish Taimoor', '0335-9911223', 'danish@email.com', 'Hyderabad');
INSERT INTO CUSTOMER VALUES (16, 'Imran Abbas', '0306-1122335', 'imran@email.com', 'Rawalpindi');
INSERT INTO CUSTOMER VALUES (17, 'Maya Ali', '0316-2233446', 'maya@email.com', 'Islamabad');
INSERT INTO CUSTOMER VALUES (18, 'Sheheryar Munawar', '0326-3344557', 'sheheryar@email.com', 'Lahore');
INSERT INTO CUSTOMER VALUES (19, 'Kubra Khan', '0336-4455668', 'kubra@email.com', 'Multan');
INSERT INTO CUSTOMER VALUES (20, 'Bilal Abbas', '0346-5566779', 'bilal.a@email.com', 'Karachi');
select * from CUSTOMER

-- 3. JEWELLERY_ITEM Table
CREATE TABLE JEWELLERY_ITEM (
    ItemID INT PRIMARY KEY,
    ItemName VARCHAR(100) NOT NULL,
    Category VARCHAR(50),     
    Material VARCHAR(50),     
    Weight DECIMAL(10, 2),
    Price DECIMAL(10, 2),
    StockQuantity INT
);
ALTER TABLE JEWELLERY_ITEM
    ADD CONSTRAINT CHK_Item_Price CHECK (Price >= 0);
ALTER TABLE JEWELLERY_ITEM
    ADD CONSTRAINT CHK_Item_Stock CHECK (StockQuantity >= 0);
ALTER TABLE JEWELLERY_ITEM
    ADD CONSTRAINT CHK_Item_Weight CHECK (Weight > 0);
-- ==========================================
-- 3. JEWELLERY_ITEM TABLE DATA (20 Records)
-- ==========================================
INSERT INTO JEWELLERY_ITEM VALUES (101, 'Gold Ring', 'Ring', 'Gold', 5.50, 45000.00, 10);
INSERT INTO JEWELLERY_ITEM VALUES (102, 'Diamond Necklace', 'Necklace', 'Diamond', 15.20, 150000.00, 3);
INSERT INTO JEWELLERY_ITEM VALUES (103, 'Silver Bangles', 'Bangles', 'Silver', 25.00, 20000.00, 12);
INSERT INTO JEWELLERY_ITEM VALUES (104, 'Gold Earrings', 'Earrings', 'Gold', 8.00, 65000.00, 8);
INSERT INTO JEWELLERY_ITEM VALUES (105, 'Platinum Band', 'Ring', 'Platinum', 6.00, 85000.00, 5);
INSERT INTO JEWELLERY_ITEM VALUES (106, 'Ruby Pendant', 'Necklace', 'Gold/Ruby', 10.00, 110000.00, 4);
INSERT INTO JEWELLERY_ITEM VALUES (107, 'Emerald Ring', 'Ring', 'Gold/Emerald', 7.20, 95000.00, 6);
INSERT INTO JEWELLERY_ITEM VALUES (108, 'Bridal Set', 'Set', 'Gold/Diamond', 50.00, 500000.00, 2);
INSERT INTO JEWELLERY_ITEM VALUES (109, 'Silver Anklets', 'Anklets', 'Silver', 30.00, 15000.00, 15);
INSERT INTO JEWELLERY_ITEM VALUES (110, 'Pearl Necklace', 'Necklace', 'Pearl', 20.00, 75000.00, 7);
INSERT INTO JEWELLERY_ITEM VALUES (111, 'Diamond Studs', 'Earrings', 'Diamond', 4.00, 120000.00, 5);
INSERT INTO JEWELLERY_ITEM VALUES (112, 'Gold Locket', 'Necklace', 'Gold', 12.50, 88000.00, 9);
INSERT INTO JEWELLERY_ITEM VALUES (113, 'Mens Gold Ring', 'Ring', 'Gold', 9.00, 78000.00, 11);
INSERT INTO JEWELLERY_ITEM VALUES (114, 'Silver Chain', 'Necklace', 'Silver', 18.00, 12000.00, 20);
INSERT INTO JEWELLERY_ITEM VALUES (115, 'Sapphire Bracelet', 'Bracelet', 'Gold/Sapphire', 14.00, 135000.00, 4);
INSERT INTO JEWELLERY_ITEM VALUES (116, 'Gold Nose Pin', 'Nose Pin', 'Gold', 2.00, 18000.00, 25);
INSERT INTO JEWELLERY_ITEM VALUES (117, 'Silver Toe Ring', 'Ring', 'Silver', 3.50, 5000.00, 30);
INSERT INTO JEWELLERY_ITEM VALUES (118, 'Diamond Bracelet', 'Bracelet', 'Diamond', 11.00, 220000.00, 3);
INSERT INTO JEWELLERY_ITEM VALUES (119, 'Platinum Necklace', 'Necklace', 'Platinum', 22.00, 310000.00, 2);
INSERT INTO JEWELLERY_ITEM VALUES (120, 'Gold Crown', 'Crown', 'Gold', 40.00, 450000.00, 1);
select * from  JEWELLERY_ITEM

-- 4. SALE Table 
CREATE TABLE SALE (
    SaleID INT PRIMARY KEY,
    CustomerID INT,
    UserID INT,
    SaleDate DATETIME,
    TotalAmount DECIMAL(10, 2),
    FOREIGN KEY (CustomerID) REFERENCES CUSTOMER(CustomerID),
    FOREIGN KEY (UserID) REFERENCES USERS(UserID)
);
ALTER TABLE SALE
    ADD CONSTRAINT CHK_Sale_TotalAmount CHECK (TotalAmount >= 0);

ALTER TABLE SALE
    ADD CONSTRAINT CHK_Sale_Date CHECK (SaleDate <= GETDATE());
-- ==========================================
-- 4. SALE TABLE DATA (20 Records)
-- ==========================================
INSERT INTO SALE VALUES (1001, 1, 1, '2026-09-01 10:30:00', 90000.00);
INSERT INTO SALE VALUES (1002, 2, 2, '2026-09-02 11:15:00', 150000.00);
INSERT INTO SALE VALUES (1003, 3, 3, '2026-09-03 12:45:00', 20000.00);
INSERT INTO SALE VALUES (1004, 4, 4, '2026-09-04 14:20:00', 65000.00);
INSERT INTO SALE VALUES (1005, 5, 5, '2026-09-05 15:10:00', 85000.00);
INSERT INTO SALE VALUES (1006, 6, 6, '2026-09-06 16:00:00', 110000.00);
INSERT INTO SALE VALUES (1007, 7, 7, '2026-09-07 17:30:00', 95000.00);
INSERT INTO SALE VALUES (1008, 8, 8, '2026-09-08 11:00:00', 500000.00);
INSERT INTO SALE VALUES (1009, 9, 9, '2026-09-09 13:20:00', 15000.00);
INSERT INTO SALE VALUES (1010, 10, 10, '2026-09-10 15:45:00', 75000.00);
INSERT INTO SALE VALUES (1011, 11, 11, '2026-09-11 09:30:00', 120000.00);
INSERT INTO SALE VALUES (1012, 12, 12, '2026-09-12 10:45:00', 88000.00);
INSERT INTO SALE VALUES (1013, 13, 13, '2026-09-13 11:20:00', 78000.00);
INSERT INTO SALE VALUES (1014, 14, 14, '2026-09-14 12:15:00', 12000.00);
INSERT INTO SALE VALUES (1015, 15, 15, '2026-09-15 14:00:00', 135000.00);
INSERT INTO SALE VALUES (1016, 16, 16, '2026-09-16 15:30:00', 18000.00);
INSERT INTO SALE VALUES (1017, 17, 17, '2026-09-17 16:20:00', 5000.00);
INSERT INTO SALE VALUES (1018, 18, 18, '2026-09-18 17:00:00', 220000.00);
INSERT INTO SALE VALUES (1019, 19, 19, '2026-09-19 11:10:00', 310000.00);
INSERT INTO SALE VALUES (1020, 20, 20, '2026-09-20 12:30:00', 450000.00);
select * from SALE

-- 5. SALE_DETAIL Table
CREATE TABLE SALE_DETAIL (
    SaleDetailID INT PRIMARY KEY,
    SaleID INT,
    ItemID INT,
    Quantity INT,
    UnitPrice DECIMAL(10, 2),
    Subtotal DECIMAL(10, 2),
    FOREIGN KEY (SaleID) REFERENCES SALE(SaleID),
    FOREIGN KEY (ItemID) REFERENCES JEWELLERY_ITEM(ItemID)
);
ALTER TABLE SALE_DETAIL
    ADD CONSTRAINT CHK_SD_Quantity CHECK (Quantity > 0);
ALTER TABLE SALE_DETAIL
    ADD CONSTRAINT CHK_SD_UnitPrice CHECK (UnitPrice >= 0);
ALTER TABLE SALE_DETAIL
    ADD CONSTRAINT CHK_SD_Subtotal CHECK (Subtotal >= 0);
-- ==========================================
-- 5. SALE_DETAIL TABLE DATA (20 Records)
-- ==========================================
INSERT INTO SALE_DETAIL VALUES (1, 1001, 101, 2, 45000.00, 90000.00);
INSERT INTO SALE_DETAIL VALUES (2, 1002, 102, 1, 150000.00, 150000.00);
INSERT INTO SALE_DETAIL VALUES (3, 1003, 103, 1, 20000.00, 20000.00);
INSERT INTO SALE_DETAIL VALUES (4, 1004, 104, 1, 65000.00, 65000.00);
INSERT INTO SALE_DETAIL VALUES (5, 1005, 105, 1, 85000.00, 85000.00);
INSERT INTO SALE_DETAIL VALUES (6, 1006, 106, 1, 110000.00, 110000.00);
INSERT INTO SALE_DETAIL VALUES (7, 1007, 107, 1, 95000.00, 95000.00);
INSERT INTO SALE_DETAIL VALUES (8, 1008, 108, 1, 500000.00, 500000.00);
INSERT INTO SALE_DETAIL VALUES (9, 1009, 109, 1, 15000.00, 15000.00);
INSERT INTO SALE_DETAIL VALUES (10, 1010, 110, 1, 75000.00, 75000.00);
INSERT INTO SALE_DETAIL VALUES (11, 1011, 111, 1, 120000.00, 120000.00);
INSERT INTO SALE_DETAIL VALUES (12, 1012, 112, 1, 88000.00, 88000.00);
INSERT INTO SALE_DETAIL VALUES (13, 1013, 113, 1, 78000.00, 78000.00);
INSERT INTO SALE_DETAIL VALUES (14, 1014, 114, 1, 12000.00, 12000.00);
INSERT INTO SALE_DETAIL VALUES (15, 1015, 115, 1, 135000.00, 135000.00);
INSERT INTO SALE_DETAIL VALUES (16, 1016, 116, 1, 18000.00, 18000.00);
INSERT INTO SALE_DETAIL VALUES (17, 1017, 117, 1, 5000.00, 5000.00);
INSERT INTO SALE_DETAIL VALUES (18, 1018, 118, 1, 220000.00, 220000.00);
INSERT INTO SALE_DETAIL VALUES (19, 1019, 119, 1, 310000.00, 310000.00);
INSERT INTO SALE_DETAIL VALUES (20, 1020, 120, 1, 450000.00, 450000.00);
select * from SALE_DETAIL
GO
--VIEWS:
--1. vw_SalesSummary (Sales / Invoice report — SALE, SALE_DETAIL, CUSTOMER, USERS, JEWELLERY_ITEM ko jod kar):
CREATE VIEW dbo.vw_SalesSummary AS
SELECT
    s.SaleID,
    s.SaleDate,
    u.Username AS StaffUsername,
    c.CustomerName,
    j.ItemName,
    j.Material,
    sd.Quantity,
    sd.UnitPrice,
    sd.Subtotal,
    s.TotalAmount
FROM SALE s
INNER JOIN USERS u ON s.UserID = u.UserID
INNER JOIN CUSTOMER c ON s.CustomerID = c.CustomerID
INNER JOIN SALE_DETAIL sd ON s.SaleID = sd.SaleID
INNER JOIN JEWELLERY_ITEM j ON sd.ItemID = j.ItemID;
GO
--2. vw_LowStockItems (JEWELLERY_ITEM table ke liye low-stock view):
CREATE VIEW dbo.vw_LowStockItems AS
SELECT
    ItemID,
    ItemName,
    Category,
    Material,
    Price,
    StockQuantity
FROM JEWELLERY_ITEM
WHERE StockQuantity <= 5;
GO

--2. Triggers
--1. trg_AfterSaleDetailInsert (SALE_DETAIL mein naya item insert hone par JEWELLERY_ITEM.StockQuantity kam karega):
CREATE TRIGGER dbo.trg_AfterSaleDetailInsert
ON SALE_DETAIL
AFTER INSERT
AS
BEGIN
    SET NOCOUNT ON;

    UPDATE j
    SET j.StockQuantity = j.StockQuantity - i.Quantity
    FROM JEWELLERY_ITEM j
    INNER JOIN inserted i ON j.ItemID = i.ItemID;
END;
GO
--2. trg_PreventNegativeStock (JEWELLERY_ITEM mein stock negative hone se rokega):
CREATE TRIGGER dbo.trg_PreventNegativeStock
ON JEWELLERY_ITEM
AFTER UPDATE
AS
BEGIN
    SET NOCOUNT ON;

    IF EXISTS (SELECT 1 FROM inserted WHERE StockQuantity < 0)
    BEGIN
        RAISERROR ('StockQuantity cannot be negative.', 16, 1);
        ROLLBACK TRANSACTION;
    END
END;
GO

--3. Functions
--1. fn_SaleTotalWeight (SALE_DETAIL + JEWELLERY_ITEM se kisi sale ka total weight nikalne ke liye):
CREATE FUNCTION dbo.fn_SaleTotalWeight (@SaleID INT)
RETURNS DECIMAL(10, 2)
AS
BEGIN
    DECLARE @TotalWeight DECIMAL(10, 2);

    SELECT @TotalWeight = ISNULL(SUM(j.Weight * sd.Quantity), 0)
    FROM SALE_DETAIL sd
    INNER JOIN JEWELLERY_ITEM j ON sd.ItemID = j.ItemID
    WHERE sd.SaleID = @SaleID;

    RETURN @TotalWeight;
END;
GO
--2. fn_CustomerTotalSpent (SALE table se kisi customer ka total kharcha nikalne ke liye):
CREATE FUNCTION dbo.fn_CustomerTotalSpent (@CustomerID INT)
RETURNS DECIMAL(10, 2)
AS
BEGIN
    DECLARE @TotalSpent DECIMAL(10, 2);

    SELECT @TotalSpent = ISNULL(SUM(TotalAmount), 0)
    FROM SALE
    WHERE CustomerID = @CustomerID;

    RETURN @TotalSpent;
END;
GO

--4. Stored Procedures
--1. sp_GetCustomerSales (CUSTOMER + SALE + SALE_DETAIL + JEWELLERY_ITEM se customer ki purchase history):
CREATE PROCEDURE dbo.sp_GetCustomerSales
    @CustomerID INT
AS
BEGIN
    SET NOCOUNT ON;

    SELECT
        s.SaleID,
        s.SaleDate,
        c.CustomerName,
        j.ItemName,
        sd.Quantity,
        sd.UnitPrice,
        sd.Subtotal,
        s.TotalAmount
    FROM SALE s
    INNER JOIN CUSTOMER c ON s.CustomerID = c.CustomerID
    INNER JOIN SALE_DETAIL sd ON s.SaleID = sd.SaleID
    INNER JOIN JEWELLERY_ITEM j ON sd.ItemID = j.ItemID
    WHERE s.CustomerID = @CustomerID
    ORDER BY s.SaleDate DESC;
END;
GO
-- 2. sp_GetItemsByMaterial (JEWELLERY_ITEM table se material ke hisab se items nikalne ke liye):
CREATE PROCEDURE dbo.sp_GetItemsByMaterial
    @Material VARCHAR(50)
AS
BEGIN
    SET NOCOUNT ON;

    SELECT
        ItemID,
        ItemName,
        Category,
        Material,
        Weight,
        Price,
        StockQuantity
    FROM JEWELLERY_ITEM
    WHERE Material = @Material;
END;
GO

--5. Relevant SQL Queries
-- 1. Low stock items (JEWELLERY_ITEM)
SELECT ItemID, ItemName, Category, Material, StockQuantity
FROM JEWELLERY_ITEM
WHERE StockQuantity <= 5
ORDER BY StockQuantity ASC;

-- 2. Total sales by material (JEWELLERY_ITEM + SALE_DETAIL)
SELECT j.Material, SUM(sd.Subtotal) AS TotalSalesAmount
FROM SALE_DETAIL sd
INNER JOIN JEWELLERY_ITEM j ON sd.ItemID = j.ItemID
GROUP BY j.Material
ORDER BY TotalSalesAmount DESC;

-- 3. Top customers by spending (CUSTOMER + SALE)
SELECT c.CustomerID, c.CustomerName, c.Address, SUM(s.TotalAmount) AS TotalSpent
FROM CUSTOMER c
INNER JOIN SALE s ON c.CustomerID = s.CustomerID
GROUP BY c.CustomerID, c.CustomerName, c.Address
ORDER BY TotalSpent DESC;

-- 4. Staff sales performance (USERS + SALE)
SELECT u.UserID, u.Username, u.Role, COUNT(s.SaleID) AS TotalOrdersHandled, SUM(s.TotalAmount) AS TotalSalesProcessed
FROM USERS u
INNER JOIN SALE s ON u.UserID = s.UserID
GROUP BY u.UserID, u.Username, u.Role
ORDER BY TotalSalesProcessed DESC;

-- 5. View, Function & Stored Procedure test calls
SELECT * FROM dbo.vw_SalesSummary;
SELECT * FROM dbo.vw_LowStockItems;
SELECT dbo.fn_SaleTotalWeight(1001) AS Sale1001Weight;
SELECT dbo.fn_CustomerTotalSpent(1) AS Customer1TotalSpent;
EXEC dbo.sp_GetCustomerSales @CustomerID = 1;
EXEC dbo.sp_GetItemsByMaterial @Material = 'Gold';
GO