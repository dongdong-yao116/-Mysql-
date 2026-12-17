-- 请选中已建好的课程库，再执行本文件。

-- 06-01　统计空床数
-- 输入宿舍编号，返回可以分配的床位数。
DELIMITER $$
CREATE FUNCTION count_free_beds(p_room_id INT)
RETURNS INT
READS SQL DATA
BEGIN
    RETURN (
        SELECT COUNT(*) FROM bed
        JOIN v_free_bed ON bed.bed_id = v_free_bed.bed_id
        WHERE bed.room_id = p_room_id
    );
END$$
DELIMITER ;

SELECT count_free_beds(1) AS free_beds;

-- 06-02　保护入住记录
-- 只能给在住记录填写退宿时间，不能直接改床位或重写已经结束的记录。
DELIMITER $$
CREATE TRIGGER protect_stay
BEFORE UPDATE ON stay
FOR EACH ROW
BEGIN
    IF OLD.check_out IS NOT NULL OR NEW.check_out IS NULL
       OR OLD.stay_id <> NEW.stay_id OR OLD.student_id <> NEW.student_id
       OR OLD.bed_id <> NEW.bed_id OR OLD.check_in <> NEW.check_in THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = '请保留原入住记录，调宿时应另建新记录';
    END IF;
END$$
DELIMITER ;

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
