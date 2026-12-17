-- 请选中已建好的课程库，再执行本文件。

-- 03-11　报修记录
INSERT INTO repair (repair_id, student_id, room_id, description, request_time, repair_status) VALUES
(1, 1, 2, '窗户把手松动', '2024-09-20 11:00', 'completed'),
(2, 1, 1, '书桌抽屉卡住', '2025-02-25 08:00', 'processing'),
(3, 2, 1, '门锁转动困难', '2025-03-02 08:00', 'pending'),
(4, 4, 4, '灯管闪烁，复查后恢复', '2025-02-03 09:10', 'cancelled');
