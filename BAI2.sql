USE RikkeiClinicDB;

DELIMITER //
CREATE PROCEDURE AddInventory(
    IN p_item_id INT,
    IN p_quantity INT,
    OUT p_ThongBao VARCHAR(100)
)
BEGIN
    IF p_quantity <= 0 THEN
        SET p_ThongBao = 'Lỗi: Số lượng vật tư nhập kho bắt buộc phải lớn hơn 0!';
    ELSE
        UPDATE Inventory
        SET stock_quantity = stock_quantity + p_quantity
        WHERE item_id = p_item_id;
        SET p_ThongBao = 'Cập nhật số lượng nhập kho thành công!';
    END IF;
END //
DELIMITER ;
CALL AddInventory(10, -500, @msg);
SELECT @msg;

CALL AddInventory(10, 50, @msg);
SELECT @msg;
