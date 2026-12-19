DELIMITER //

CREATE PROCEDURE sp_update_shipment_status (
    IN p_shipment_id INT,
    IN p_hub_id INT,
    IN p_new_status VARCHAR(40),
    IN p_notes TEXT
)
BEGIN
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
    END;

    START TRANSACTION;

    -- 1. تحديث حالة الشحنة الحالية
    UPDATE shipments
    SET
        current_status = p_new_status,
        delivered_at = CASE WHEN p_new_status = 'delivered' THEN CURRENT_TIMESTAMP ELSE delivered_at END
    WHERE shipment_id = p_shipment_id;

    -- 2. تسجيل الحركة في السجل (Audit Log)
    INSERT INTO tracking_events (shipment_id, hub_id, status, notes)
    VALUES (p_shipment_id, p_hub_id, p_new_status, p_notes);

    COMMIT;
END //

DELIMITER ;
