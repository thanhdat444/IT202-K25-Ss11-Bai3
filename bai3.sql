CREATE DATABASE RikkeiClinicDB;

USE RikkeiClinicDB;

DELIMITER \\
CREATE PROCEDURE Calculate_Discharge_Payment (p_total_cost DECIMAL(12,0), p_patient_type VARCHAR(25), 
											OUT p_final_amount DECIMAL(12,0), OUT p_message VARCHAR(100))
BEGIN

	IF p_total_cost < 0 THEN
    
		SET p_final_amount = 0;
		SET p_message = 'Lỗi: Chi phí không hợp lệ';
    
    ELSE 
    
		IF p_patient_type = 'BHYT' THEN
			SET p_final_amount = p_total_cost * 0.2;
		ELSEIF p_patient_type = 'VIP' THEN
			SET p_final_amount = p_total_cost * 0.9;
		ELSEIF p_patient_type = 'THUONG' THEN
			SET p_final_amount = p_total_cost;
		ELSE 
			SET p_final_amount = 0;
            SET p_message = 'Lỗi: Diện bệnh nhân không hợp lệ';
		END IF;
        
        IF p_patient_type IN ('BHYT', 'VIP', 'THUONG') THEN
			SET p_message = 'Đã tính toán xong';
		END IF;
        
	END IF;
END \\
DELIMITER ;

CALL Calculate_Discharge_Payment(-100000000 , 'TEST', @final_amount, @message);

SELECT @final_amount final_amount, @message message;