-- BAI 3
-- 1. Xac dinh du lieu dau vao va dau ra
--    - Dau vao:
--      + p_total_price: tong chi phi kham/chua benh cua benh nhan.
--      + p_patient_type: loai benh nhan, gom BHYT, VIP, THUONG.
--    - Dau ra:
--      + p_final_price: so tien benh nhan phai thanh toan sau khi tinh theo loai.
--
-- 2. De xuat loai tham so phu hop
--    - IN:
--      + p_total_price vi day la du lieu dua vao de tinh toan.
--      + p_patient_type vi day la du lieu xac dinh quy tac tinh tien.
--    - OUT:
--      + p_final_price vi day la ket qua can tra ve sau khi xu ly.
--
-- 3. Giai phap
--    - Tao stored procedure nhan vao tong chi phi va loai benh nhan.
--    - Kiem tra tong chi phi:
--      + Neu am thi chan xu ly va thong bao loi bang SIGNAL.
--    - Xet loai benh nhan:
--      + BHYT: benh nhan chi tra 20% tong chi phi.
--      + VIP: benh nhan duoc giam 10%, chi tra 90% tong chi phi.
--      + THUONG: benh nhan tra 100% tong chi phi.
--    - Gan ket qua vao tham so OUT de tra ve cho nguoi dung.
--
-- 4. Cac buoc thuc hien
--    - Buoc 1: Xoa thu tuc cu neu da ton tai.
--    - Buoc 2: Tao thu tuc voi tham so IN va OUT.
--    - Buoc 3: Kiem tra du lieu tong chi phi co am hay khong.
--    - Buoc 4: Neu hop le, tinh tien theo tung loai benh nhan.
--    - Buoc 5: Goi thu tuc de kiem thu cac truong hop theo de bai.

DROP PROCEDURE IF EXISTS totalPrice;

DELIMITER //

CREATE PROCEDURE totalPrice( IN p_total_price DECIMAL(10,2), IN p_patient_type VARCHAR(10), OUT p_final_price DECIMAL(10,2))
BEGIN
    IF p_total_price < 0 THEN
        SELECT 'Loi: Tong chi phi khong duoc am.' AS error_message;
        RETURN;
    END IF;

    IF p_patient_type = 'BHYT' THEN
        SET p_final_price = p_total_price * 0.2;
    ELSEIF p_patient_type = 'VIP' THEN
        SET p_final_price = p_total_price * 0.9;
    ELSEIF p_patient_type = 'THUONG' THEN
        SET p_final_price = p_total_price;

    END IF;
END //

DELIMITER ;

CALL totalPrice(1000000, 'BHYT', @result_bhyt);
SELECT @result_bhyt AS ket_qua_bhyt;


CALL totalPrice(1000000, 'VIP', @result_vip);
SELECT @result_vip AS ket_qua_vip;

CALL totalPrice(1000000, 'THUONG', @result_thuong);
SELECT @result_thuong AS ket_qua_thuong;

CALL totalPrice(-500000, 'BHYT', @result_error);
