CREATE DATABASE IF NOT EXISTS ShoesStore;
USE ShoesStore;

CREATE TABLE IF NOT EXISTS Roles (
    RoleID INT PRIMARY KEY AUTO_INCREMENT,
    RoleName VARCHAR(50) NOT NULL
);

CREATE TABLE IF NOT EXISTS Users (
    UserID INT PRIMARY KEY AUTO_INCREMENT,
    UserFullName VARCHAR(100) NOT NULL,
    UserLogin VARCHAR(50) NOT NULL UNIQUE,
    UserPassword VARCHAR(50) NOT NULL,
    UserRole INT NOT NULL,
    FOREIGN KEY (UserRole) REFERENCES Roles(RoleID) ON DELETE CASCADE
);

CREATE TABLE IF NOT EXISTS Products (
    ProductArticleNumber VARCHAR(50) PRIMARY KEY, 
    ProductName VARCHAR(100) NOT NULL,
    ProductDescription TEXT,
    ProductCategory VARCHAR(50),
    ProductManufacturer VARCHAR(50),
    ProductCost DECIMAL(10, 2) NOT NULL,
    ProductDiscountAmount TINYINT DEFAULT 0,
    ProductQuantityInStock INT NOT NULL,
    ProductStatus VARCHAR(50),
    ProductPhoto VARCHAR(255)
);


INSERT INTO Roles (RoleName) VALUES ('Администратор'), ('Менеджер'), ('Клиент');

INSERT INTO Users (UserFullName, UserLogin, UserPassword, UserRole) 
VALUES ('Иванов Иван Иванович', 'admin', 'admin123', 1);

INSERT INTO Products (ProductArticleNumber, ProductName, ProductCost, ProductDiscountAmount, ProductQuantityInStock, ProductDescription)
VALUES 
('B709R4', 'Кроссовки Nike Air', 10000.00, 20, 5, 'Беговые кроссовки'),
('A112T3', 'Ботинки зимние', 15000.00, 5, 0, 'Кожаные ботинки с мехом'),
('C555Y1', 'Кеды Converse', 7000.00, 0, 12, 'Классические кеды');