-- 请选中已建好的课程库，再执行本文件。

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
