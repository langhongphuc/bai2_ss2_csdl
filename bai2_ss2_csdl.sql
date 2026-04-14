-- Bài 2
-- Phân tích
-- Email có thể trống nên có thể bị crash liên tục
-- Cần thêm điều kiện tuổi không âm
CREATE TABLE CUSTOMERS (
CustomerID INT PRIMARY KEY,
FullName VARCHAR(100),
Email VARCHAR(100),
Age INT
);

ALTER TABLE CUSTOMERS
MODIFY Email VARCHAR(100) NOT NULL;

ALTER TABLE CUSTOMERS
ADD CONSTRAINT check_age CHECK(Age >= 0);