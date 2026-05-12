CREATE DATABASE HospitalManagement;
USE HospitalManagement;


CREATE TABLE Patients (
    PatientID INT AUTO_INCREMENT PRIMARY KEY,
    Full_Name VARCHAR(255),
    Phone VARCHAR(20),
    Age INT,
    Address VARCHAR(255)
);

DELIMITER //
CREATE PROCEDURE SeedPatients()
BEGIN
    DECLARE i INT DEFAULT 1;
    SET autocommit = 0;
    WHILE i <= 500000 DO
        INSERT INTO Patients (Full_Name, Phone, Age, Address)
        VALUES (CONCAT('Patient ', i), CONCAT('090', i), FLOOR(RAND()*100), 'Ho Chi Minh City');
        IF i % 10000 = 0 THEN
            COMMIT;
        END IF;
        SET i = i + 1;
    END WHILE;
    COMMIT;
    SET autocommit = 1;
END //
DELIMITER ;

-- Gọi procedure để nạp dữ liệu
CALL SeedPatients();


-- Đo thời gian thực thi 
SELECT * FROM Patients WHERE Phone = '090456789';

-- Phân tích cách vận hành
EXPLAIN SELECT * FROM Patients WHERE Phone = '090456789';
-- Kết quả dự kiến: type = ALL (Full Table Scan), rows ≈ 500,000

-- Tạo Index trên cột Phone
CREATE INDEX idx_phone ON Patients(Phone);

-- Đo lại thời gian thực thi
SELECT * FROM Patients WHERE Phone = '090456789';

-- Phân tích lại
EXPLAIN SELECT * FROM Patients WHERE Phone = '090456789';
-- Kết quả dự kiến: type = ref, rows = 1
