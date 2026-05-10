DELIMITER //

CREATE TRIGGER PreventPastAppointments
BEFORE UPDATE ON Appointments FOR EACH ROW
BEGIN
    IF NEW.appointment_date < NOW() THEN SIGNAL SQLSTATE '45000'
		SET MESSAGE_TEXT = 'Lỗi: Không thể đặt lịch khám vào thời điểm trong quá khứ';
    END IF;
END//

DELIMITER ;