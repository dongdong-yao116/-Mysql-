-- 请选中已建好的课程库，再执行本文件。

-- 06-03　限制宿舍床位数
-- 新增床位时，维修和停用的床也计入已建床位数。
DELIMITER $$
CREATE TRIGGER check_capacity
BEFORE INSERT ON bed
FOR EACH ROW
BEGIN
    DECLARE v_capacity INT;
    SELECT capacity INTO v_capacity
    FROM room WHERE room_id = NEW.room_id FOR UPDATE;

    IF (SELECT COUNT(*) FROM bed WHERE room_id = NEW.room_id) >= v_capacity THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = '床位数量已达到核定容量';
    END IF;
END$$
DELIMITER ;
