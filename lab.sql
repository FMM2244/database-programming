
INSERT INTO Customer (CustomerID, FirstName, LastName, Email)
VALUES (101, 'Ahmad', 'Ali', 'ahmad@gmail.com');

INSERT INTO Customer (CustomerID, FirstName, LastName, City, Email)
VALUES (102, 'Sara', 'Khaled', 'Irbid', 'sara@gmail.com');

INSERT INTO Customer (CustomerID, FirstName, LastName, City, Email)
VALUES (103, 'Omar', 'Sami', 'Zarqa', 'omar@gmail.com');

INSERT INTO Customer (CustomerID, FirstName, LastName, City, Email)
VALUES (104, 'Lina', 'Ahmad', 'Amman', 'lina@gmail.com');

INSERT INTO CustomerPhone (PhoneNumber, CustomerID)
VALUES ('0791112233', 101);

INSERT INTO CustomerPhone (PhoneNumber, CustomerID)
VALUES ('0782223344', 101);

INSERT INTO CustomerPhone (PhoneNumber, CustomerID)
VALUES ('0773334455', 102);

INSERT INTO CustomerPhone (PhoneNumber, CustomerID)
VALUES ('0794445566', 103);

INSERT INTO CustomerPhone (PhoneNumber, CustomerID)
VALUES ('0785556677', 104);




INSERT INTO Car
(PlateNumber, Brand, Model, Color, ManufacturingYear, CustomerID)
VALUES ('10-12345', 'Toyota', 'Corolla', 'White', 2020, 101);

INSERT INTO Car
(PlateNumber, Brand, Model, Color, ManufacturingYear, CustomerID)
VALUES ('20-23456', 'Hyundai', 'Elantra', 'Black', 2022, 102);

INSERT INTO Car
(PlateNumber, Brand, Model, Color, ManufacturingYear, CustomerID)
VALUES ('30-34567', 'Kia', 'Sportage', 'Silver', 2021, 103);

INSERT INTO Car
(PlateNumber, Brand, Model, Color, ManufacturingYear, CustomerID)
VALUES ('40-45678', 'BMW', 'X5', 'Blue', 2023, 104);


INSERT INTO Service (ServiceID, Name, StandardPrice)
VALUES (1, 'Oil Change', 25);

INSERT INTO Service (ServiceID, Name, StandardPrice)
VALUES (2, 'Tire Replacement', 80);

INSERT INTO Service (ServiceID, Name, StandardPrice)
VALUES (3, 'Engine Repair', 250);

INSERT INTO Service (ServiceID, Name, StandardPrice)
VALUES (4, 'Car Wash', 10);

INSERT INTO Service (ServiceID, Name, StandardPrice)
VALUES (5, 'Brake Inspection', 40);



INSERT INTO RepairOrders
(OrderNumber, OpenDate, Status, Description, CustomerID)
VALUES (1001, DATE '2026-10-01', 'Open',
        'Oil change required', 101);

INSERT INTO RepairOrders
(OrderNumber, OpenDate, Status, Description, CustomerID)
VALUES (1002, DATE '2026-10-02', 'In Progress',
        'Engine problem', 102);

INSERT INTO RepairOrders
(OrderNumber, OpenDate, Status, Description, CustomerID)
VALUES (1003, DATE '2026-10-03', 'Completed',
        'Tire replacement', 103);

INSERT INTO RepairOrders
(OrderNumber, OpenDate, Status, Description, CustomerID)
VALUES (1004, DATE '2026-10-04', 'Open',
        'Brake inspection', 104);


INSERT INTO OrderServices (OrderNumber, ServiceID)
VALUES (1001, 1);

INSERT INTO OrderServices (OrderNumber, ServiceID)
VALUES (1001, 4);

INSERT INTO OrderServices (OrderNumber, ServiceID)
VALUES (1002, 3);

INSERT INTO OrderServices (OrderNumber, ServiceID)
VALUES (1003, 2);


UPDATE Customer
SET City = 'Amman'
WHERE CustomerID = 102;



UPDATE Customer
SET Email = 'omar.sami@gmail.com'
WHERE CustomerID = 103;



UPDATE Service
SET StandardPrice = 30
WHERE ServiceID = 1;


UPDATE Service
SET StandardPrice = StandardPrice * 1.10
WHERE ServiceID = 3;



SELECT
    Customer.FirstName,
    Customer.LastName,
    Car.Brand,
    Car.Model,
    Car.PlateNumber
FROM Customer
INNER JOIN Car
ON Customer.CustomerID = Car.CustomerID;

SELECT
    Customer.CustomerID,
    Customer.FirstName,
    RepairOrders.OrderNumber,
    RepairOrders.Status
FROM Customer
LEFT JOIN RepairOrders
ON Customer.CustomerID = RepairOrders.CustomerID;



SELECT
    Service.ServiceID,
    Service.Name,
    OrderServices.OrderNumber
FROM Service
LEFT JOIN OrderServices
ON Service.ServiceID = OrderServices.ServiceID;




DELETE FROM CustomerPhone
WHERE PhoneNumber = '0785556677'
AND CustomerID = 104;



DELETE FROM CustomerPhone
WHERE CustomerID = 101;




DELETE FROM OrderServices
WHERE OrderNumber = 1001
AND ServiceID = 4;



DELETE FROM OrderServices
WHERE OrderNumber = 1003;



COMMIT;

