create database ss7b3;
use ss7b3;
CREATE TABLE Students (
    student_id INT PRIMARY KEY,
    student_name VARCHAR(100)
);
CREATE TABLE Payments (
    payment_id INT PRIMARY KEY,
    student_id INT,
    salary DECIMAL(10,2),
    payment_date DATE
);
INSERT INTO Students (student_id, student_name)
VALUES
(1, 'Nguyễn Văn A'),
(2, 'Trần Thị B'),
(3, 'Lê Văn C'),
(4, 'Phạm Thị D'),
(5, 'Hoàng Văn E');

INSERT INTO Payments (payment_id, student_id, salary, payment_date)
VALUES
(101, 1, 2000000, '2024-03-10'),
(102, 1, 1500000, '2024-06-15'),
(103, 3, 5000000, '2024-01-20'),
(104, 5, 3000000, '2023-12-25');

SELECT *
FROM Students
WHERE student_id NOT IN (
    SELECT student_id
    FROM Payments
    WHERE YEAR(payment_date) = 2024
);