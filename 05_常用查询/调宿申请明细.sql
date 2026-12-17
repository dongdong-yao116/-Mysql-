-- 请选中已建好的课程库，再执行本文件。

-- 05-08　调宿申请明细
SELECT student.name, stay.bed_id AS original_bed_id, transfer_request.target_bed_id,
       transfer_request.approval_status, dorm_admin.name AS approver
FROM transfer_request
JOIN stay ON transfer_request.original_stay_id = stay.stay_id
JOIN student ON stay.student_id = student.student_id
LEFT JOIN dorm_admin ON transfer_request.approver_id = dorm_admin.admin_id
ORDER BY transfer_request.request_id;
