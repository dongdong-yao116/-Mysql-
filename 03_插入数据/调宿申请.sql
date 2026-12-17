-- 请选中已建好的课程库，再执行本文件。

-- 03-10　调宿申请
INSERT INTO transfer_request (request_id, original_stay_id, target_bed_id, request_time,
                    approval_status, approver_id, approval_time, approval_note) VALUES
(1, 1, 1, '2024-09-30 13:00', 'approved', 1, '2024-10-01 09:00', '同意调入'),
(2, 3, 6, '2024-10-10 08:00', 'rejected', 1, '2024-10-10 11:00', '材料不全'),
(3, 4, 12, '2024-10-12 14:00', 'cancelled', NULL, NULL, '本人撤销'),
(4, 6, 14, '2025-03-01 10:00', 'pending', NULL, NULL, NULL);
