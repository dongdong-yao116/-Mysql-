-- 请选中已建好的课程库，再执行本文件。

-- 07-01　办理入住
DELIMITER $$
CREATE PROCEDURE sp_check_in(p_student_no VARCHAR(20), p_bed_id INT)
BEGIN
    DECLARE v_student_id, v_bed_id INT;
    DECLARE v_gender CHAR(1);
    -- 任何一步出错，撤销本次操作。
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        RESIGNAL;
    END;

    START TRANSACTION;
    SELECT student_id, gender INTO v_student_id, v_gender
    FROM student WHERE student_no = p_student_no FOR UPDATE;

    IF v_student_id IS NULL THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = '学号不存在';
    END IF;
    IF EXISTS (SELECT 1 FROM stay WHERE active_student = v_student_id) THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = '学生已经入住';
    END IF;

    SELECT bed.bed_id INTO v_bed_id
    FROM bed
    JOIN room ON bed.room_id = room.room_id
    JOIN building ON room.building_id = building.building_id
    WHERE bed.bed_id = p_bed_id AND bed.bed_status = 'available'
      AND building.gender_limit = v_gender
    FOR UPDATE;

    IF v_bed_id IS NULL OR EXISTS (SELECT 1 FROM stay WHERE active_bed = p_bed_id) THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = '床位不可用、已占用或不符合住宿条件';
    END IF;

    INSERT INTO stay (student_id, bed_id) VALUES (v_student_id, p_bed_id);
    COMMIT;
END$$
DELIMITER ;
