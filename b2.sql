DROP PROCEDURE IF EXISTS TransferBed;

DELIMITER //
CREATE PROCEDURE TransferBed(
    IN p_patient_id INT,
    IN p_new_bed_id INT
)
BEGIN
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        SELECT 'Chuyen giuong that bai - Da rollback du lieu!' AS Message;
    END;
    START TRANSACTION;
    UPDATE Beds
    SET patient_id = NULL
    WHERE patient_id = p_patient_id;
    SIGNAL SQLSTATE '24000'
    SET MESSAGE_TEXT = 'Loi he thong: Mat ket noi may chu!';
    UPDATE Beds
    SET patient_id = p_patient_id
    WHERE bed_id = p_new_bed_id;
    COMMIT;
END //

DELIMITER ;
CALL TransferBed(1, 201);
SELECT * FROM Beds;