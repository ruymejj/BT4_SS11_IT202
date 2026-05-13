CREATE DATABASE hospital_db;
USE hospital_db;

CREATE TABLE patients (
    patient_id INT PRIMARY KEY AUTO_INCREMENT,
    full_name VARCHAR(100),
    phone VARCHAR(15) UNIQUE,
    debt DECIMAL(12,2)
);

INSERT INTO patients(full_name, phone, debt)
VALUES
('Nguyen Van A', '0901234567', 500000),
('Tran Thi B', '0912345678', 1200000),
('Le Van C', '0988888888', 300000);

DELIMITER $$

CREATE PROCEDURE GetPatientDebt(
    IN p_patient_id INT,
    IN p_phone VARCHAR(15),
    OUT p_total_debt DECIMAL(12,2),
    OUT p_message VARCHAR(100)
)
BEGIN
    IF p_patient_id IS NULL AND p_phone IS NULL THEN
        SET p_total_debt = 0;
        SET p_message = 'Lỗi: Vui lòng nhập ID hoặc số điện thoại';

    ELSE
        SELECT debt
        INTO p_total_debt
        FROM patients
        WHERE 
            (p_patient_id IS NOT NULL AND patient_id = p_patient_id)
            OR
            (p_phone IS NOT NULL AND phone = p_phone)
        LIMIT 1;

        IF p_total_debt IS NULL THEN
            SET p_total_debt = 0;
            SET p_message = 'Không tìm thấy bệnh nhân';
        ELSE
            SET p_message = 'Tra cứu thành công';
        END IF;
    END IF;
END $$

DELIMITER ;

CALL GetPatientDebt(1, NULL, @debt, @msg);
SELECT @debt, @msg;

CALL GetPatientDebt(NULL, '0912345678', @debt, @msg);
SELECT @debt, @msg;

CALL GetPatientDebt(NULL, NULL, @debt, @msg);
SELECT @debt, @msg;

CALL GetPatientDebt(999, NULL, @debt, @msg);
SELECT @debt, @msg;