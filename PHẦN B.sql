-- PHẨN B - THIẾT KẾ VÀ TRIỂN KHAI

CREATE DATABASE ClinicDebtSystem;
USE ClinicDebtSystem;

CREATE TABLE Patients (
    patient_id INT PRIMARY KEY,
    patient_name VARCHAR(100),
    phone VARCHAR(20),
    total_debt DECIMAL(10,2)
);

INSERT INTO Patients VALUES
(1, 'Nguyen Van A', '0901111111', 1500000),
(2, 'Tran Thi B', '0902222222', 2500000),
(3, 'Le Van C', '0903333333', 0),
(4, 'Pham Thi D', '0904444444', 3200000);

DELIMITER //

CREATE PROCEDURE GetPatientDebt(

    IN p_patient_id INT,
    IN p_phone VARCHAR(20),

    OUT p_total_debt DECIMAL(10,2),
    OUT p_message VARCHAR(100)

)

BEGIN

    IF p_patient_id IS NULL
       AND p_phone IS NULL THEN

        SET p_total_debt = 0;
        SET p_message = 'Lỗi: Phải nhập ID hoặc Số điện thoại';

    ELSEIF p_patient_id IS NOT NULL THEN

        SELECT total_debt
        INTO p_total_debt
        FROM Patients
        WHERE patient_id = p_patient_id
        LIMIT 1;

        IF p_total_debt IS NULL THEN

            SET p_total_debt = 0;
            SET p_message = 'Không tìm thấy bệnh nhân';

        ELSE

            SET p_message = 'Tra cứu thành công';

        END IF;

    ELSEIF p_phone IS NOT NULL THEN

        SELECT total_debt
        INTO p_total_debt
        FROM Patients
        WHERE phone = p_phone
        LIMIT 1;

        IF p_total_debt IS NULL THEN

            SET p_total_debt = 0;
            SET p_message = 'Không tìm thấy bệnh nhân';

        ELSE

            SET p_message = 'Tra cứu thành công';

        END IF;

    END IF;

END //

DELIMITER ;

CALL GetPatientDebt(
    1,
    NULL,
    @total_debt,
    @message
);

SELECT @total_debt, @message;

CALL GetPatientDebt(
    NULL,
    '0902222222',
    @total_debt,
    @message
);

SELECT @total_debt, @message;

CALL GetPatientDebt(
    NULL,
    NULL,
    @total_debt,
    @message
);

SELECT @total_debt, @message;

CALL GetPatientDebt(
    999,
    NULL,
    @total_debt,
    @message
);

SELECT @total_debt, @message;