-- 请选中已建好的课程库，再执行本文件。

-- 07-03　审批调宿
DELIMITER $$
CREATE PROCEDURE sp_review_transfer(p_request_id INT, p_admin_id INT, p_approve BOOLEAN, p_note VARCHAR(100))
BEGIN
    DECLARE v_stay_id, v_student_id, v_target_bed, v_admin_id INT;
    DECLARE v_gender, v_gender_limit CHAR(1);
    DECLARE v_status VARCHAR(10);
    DECLARE v_time DATETIME(6);
    -- 任何一步出错，撤销本次操作。
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        RESIGNAL;
    END;

    START TRANSACTION;
    -- 找到仍在住、仍待审批的申请，防止重复审批。
    SELECT stay.stay_id, student.student_id, student.gender, transfer_request.target_bed_id
    INTO v_stay_id, v_student_id, v_gender, v_target_bed
    FROM student
    JOIN stay ON student.student_id = stay.active_student
    JOIN transfer_request ON stay.stay_id = transfer_request.original_stay_id
    WHERE transfer_request.request_id = p_request_id AND transfer_request.approval_status = 'pending'
    FOR UPDATE;

    IF v_stay_id IS NULL THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = '申请不存在、已处理或学生已退宿';
    END IF;

    SELECT building.admin_id, building.gender_limit, bed.bed_status
    INTO v_admin_id, v_gender_limit, v_status
    FROM bed
    JOIN room ON bed.room_id = room.room_id
    JOIN building ON room.building_id = building.building_id
    WHERE bed.bed_id = v_target_bed FOR UPDATE;

    IF p_admin_id IS NULL OR p_admin_id <> v_admin_id THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = '请由目标楼栋的管理员审批';
    END IF;
    IF p_approve IS NULL OR p_approve NOT IN (0, 1) THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = '审批结果只能是同意或拒绝';
    END IF;

    SET v_time = NOW(6);
    IF p_approve THEN
        -- 审批时再次检查目标床位。换床的两条记录使用同一时间。
        IF v_status <> 'available' OR v_gender <> v_gender_limit
           OR EXISTS (SELECT 1 FROM stay WHERE active_bed = v_target_bed) THEN
            SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = '目标床位不符合调宿条件';
        END IF;

        UPDATE stay SET check_out = v_time WHERE stay_id = v_stay_id;
        INSERT INTO stay (student_id, bed_id, check_in)
        VALUES (v_student_id, v_target_bed, v_time);
    END IF;

    -- 拒绝时只更新申请，不改变原住宿。
    UPDATE transfer_request
    SET approval_status = IF(p_approve, 'approved', 'rejected'),
        approver_id = p_admin_id, approval_time = v_time, approval_note = p_note
    WHERE request_id = p_request_id;
    COMMIT;
END$$
DELIMITER ;
