-- 请选中已建好的课程库，再执行本文件。

-- 08-01　入住
-- 先给林川分配松园一舍 101 室的 03 床。
CALL sp_check_in('20240009', 3);
SELECT * FROM v_current_stay WHERE student_no = '20240009';

-- 08-02　报修与处理
-- 从在住记录获取报修地点。
INSERT INTO repair (student_id, room_id, description)
SELECT student.student_id, bed.room_id, '门把手松动'
FROM student
JOIN stay ON student.student_id = stay.active_student
JOIN bed ON stay.bed_id = bed.bed_id
WHERE student.student_no = '20240009';

SET @repair_id = LAST_INSERT_ID();
UPDATE repair SET repair_status = 'processing' WHERE repair_id = @repair_id;
UPDATE repair SET repair_status = 'completed' WHERE repair_id = @repair_id;
SELECT * FROM repair WHERE repair_id = @repair_id;

-- 08-03　申请调宿
-- 林川申请调到松园三舍，目标床位编号为 14。
CALL sp_apply_transfer('20240009', 14);
SELECT * FROM transfer_request WHERE approval_status = 'pending';

-- 08-04　批准调宿
-- 按学号找到林川的待审批申请，避免把申请编号写死。
SET @request_id = (
    SELECT transfer_request.request_id
    FROM transfer_request
    JOIN stay ON transfer_request.original_stay_id = stay.stay_id
    JOIN student ON stay.student_id = student.student_id
    WHERE student.student_no = '20240009' AND transfer_request.approval_status = 'pending'
);

-- 3 号管理员负责松园三舍。第三个参数为 1 表示同意，0 表示拒绝。
CALL sp_review_transfer(@request_id, 3, 1, '同意调入');
SELECT * FROM v_current_stay WHERE student_no = '20240009';

-- 08-05　来访与离开
INSERT INTO visit (visitor_name, student_id, registrar_id)
VALUES ('访客丙', 9, 3);

SET @visit_id = LAST_INSERT_ID();
UPDATE visit SET leave_time = NOW() WHERE visit_id = @visit_id;
SELECT * FROM visit WHERE visit_id = @visit_id;

-- 08-06　卫生检查
INSERT INTO inspection (room_id, inspection_date, score, remarks, inspector_id)
VALUES (5, CURDATE(), 95, '地面整洁，物品摆放有序', 3);

SELECT * FROM inspection WHERE room_id = 5 ORDER BY inspection_id DESC;

-- 08-07　退宿
-- 退宿后当前床位为空，历史里仍能查到两段住宿记录。
CALL sp_check_out('20240009');
SELECT * FROM v_current_stay WHERE student_no = '20240009';
SELECT stay_id, bed_id, check_in, check_out
FROM stay WHERE student_id = 9 ORDER BY stay_id;

-- 08-08　删除与回滚
-- 选中本段一起执行。临时删除一条已离开的访客记录，再回滚恢复。
START TRANSACTION;
DELETE FROM visit WHERE visit_id = 1 AND leave_time IS NOT NULL;
SELECT COUNT(*) AS after_delete FROM visit WHERE visit_id = 1;
ROLLBACK;
SELECT COUNT(*) AS after_rollback FROM visit WHERE visit_id = 1;
