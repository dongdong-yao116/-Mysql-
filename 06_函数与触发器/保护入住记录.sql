-- 请选中已建好的课程库，再执行本文件。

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
