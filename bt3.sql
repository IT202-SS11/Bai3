DELIMITER //

CREATE PROCEDURE CalculateHospitalFee(
    IN p_TotalCost DECIMAL(18,2),
    IN p_PatientType VARCHAR(20),
    OUT p_FinalAmount DECIMAL(18,2),
    OUT p_Message VARCHAR(100)
)
BEGIN
    IF p_TotalCost < 0 THEN
        SET p_FinalAmount = 0;
        SET p_Message = 'Chi phí không hợp lệ';
    ELSEIF p_PatientType = 'BHYT' THEN
        SET p_FinalAmount = p_TotalCost * 0.2;
        SET p_Message = 'Đã tính toán xong';
    ELSEIF p_PatientType = 'VIP' THEN
        SET p_FinalAmount = p_TotalCost * 0.9;
        SET p_Message = 'Đã tính toán xong';
    ELSE
        SET p_FinalAmount = p_TotalCost;
        SET p_Message = 'Đã tính toán xong';
    END IF;
END //

DELIMITER ;