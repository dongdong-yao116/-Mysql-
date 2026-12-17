-- 请选中已建好的课程库，再执行本文件。

-- 07-04　办理退宿
DELIMITER $$
CREATE PROCEDURE sp_check_out(p_student_no VARCHAR(20))
BEGIN
    DECLARE v_stay_id INT;
    -- 任何一步出错，撤销本次操作。
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        RESIGNAL;
    END;

    START TRANSACTION;
    SELECT stay.stay_id INTO v_stay_id
    FROM student JOIN stay ON student.student_id = stay.active_student
    WHERE student.student_no = p_student_no FOR UPDATE;

    IF v_stay_id IS NULL THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = '该学生没有在住记录';
    END IF;

    -- 退宿保留历史，同时取消未处理的调宿申请。
    UPDATE stay SET check_out = NOW(6) WHERE stay_id = v_stay_id;
    UPDATE transfer_request SET approval_status = 'cancelled', approval_note = '退宿自动取消'
    WHERE original_stay_id = v_stay_id AND approval_status = 'pending';
    COMMIT;
END$$
DELIMITER ;
