-- 请选中已建好的课程库，再执行本文件。

-- 03-01　学院
INSERT INTO college (college_id, college_name, phone, office) VALUES
(1, '信息工程学院', '0000-1001', '明理楼 201'),
(2, '外国语学院', '0000-1002', '文华楼 301');

-- 03-02　专业
INSERT INTO major (major_id, major_name, years_of_study, college_id) VALUES
(1, '计算机科学与技术', 4, 1),
(2, '软件工程', 4, 1),
(3, '英语', 4, 2),
(4, '翻译', 4, 2);

-- 03-03　班级
INSERT INTO classes (class_id, class_name, admission_year, major_id) VALUES
(1, '计科一班', 2024, 1),
(2, '软件一班', 2024, 2),
(3, '英语一班', 2024, 3),
(4, '翻译二班', 2024, 4);

-- 03-04　学生
-- 以下均为虚构的课程演示数据。
INSERT INTO student (student_id, student_no, name, gender, phone, class_id) VALUES
(1, '20240001', '陈子安', '男', '000-0001', 1),
(2, '20240002', '陆远', '男', '000-0002', 1),
(3, '20240003', '许知夏', '女', '000-0003', 2),
(4, '20240004', '叶清宁', '女', '000-0004', 3),
(5, '20240005', '高朗', '男', '000-0005', 2),
(6, '20240006', '沈一帆', '男', '000-0006', 4),
(7, '20240007', '唐语', '女', '000-0007', 3),
(8, '20240008', '周禾', '女', '000-0008', 4),
(9, '20240009', '林川', '男', '000-0009', 2),
(10, '20240010', '宋景', '男', '000-0010', 1),
(11, '20240011', '韩月', '女', '000-0011', 4),
(12, '20240012', '夏阳', '男', '000-0012', 3);

-- 03-05　宿舍管理员
INSERT INTO dorm_admin (admin_id, name, phone) VALUES
(1, '赵明', '000-1001'),
(2, '郭青', '000-1002'),
(3, '王松', '000-1003');

-- 03-06　宿舍楼
INSERT INTO building (building_id, building_name, gender_limit, admin_id) VALUES
(1, '松园一舍', '男', 1),
(2, '竹园二舍', '女', 2),
(3, '松园三舍', '男', 3);

-- 03-07　宿舍
INSERT INTO room (room_id, room_no, capacity, room_type, building_id) VALUES
(1, '101', 4, '标准间', 1),
(2, '102', 3, '标准间', 1),
(3, '201', 4, '标准间', 2),
(4, '202', 2, '双人间', 2),
(5, '101', 3, '标准间', 3),
(6, '102', 2, '双人间', 3);

-- 03-08　床位
INSERT INTO bed (bed_id, bed_no, bed_status, room_id) VALUES
(1, '01', 'available', 1),
(2, '02', 'available', 1),
(3, '03', 'available', 1),
(4, '04', 'maintenance', 1),
(5, '01', 'available', 2),
(6, '02', 'available', 2),
(7, '03', 'disabled', 2),
(8, '01', 'available', 3),
(9, '02', 'available', 3),
(10, '03', 'available', 3),
(11, '01', 'available', 4),
(12, '02', 'available', 4),
(13, '01', 'available', 5),
(14, '02', 'available', 5),
(15, '01', 'maintenance', 6),
(16, '02', 'disabled', 6);

-- 03-09　入住记录
INSERT INTO stay (stay_id, student_id, bed_id, check_in, check_out) VALUES
(1, 1, 5, '2024-09-01 08:00', '2024-10-01 09:00'),
(2, 1, 1, '2024-10-01 09:00', NULL),
(3, 2, 2, '2024-09-01 09:00', NULL),
(4, 3, 8, '2024-09-02 08:30', NULL),
(5, 4, 11, '2024-09-02 09:00', NULL),
(6, 5, 5, '2024-10-02 08:00', NULL),
(7, 6, 13, '2024-09-02 08:00', NULL),
(8, 7, 9, '2024-09-01 09:00', '2025-01-12 16:00');

-- 03-10　调宿申请
INSERT INTO transfer_request (request_id, original_stay_id, target_bed_id, request_time,
                    approval_status, approver_id, approval_time, approval_note) VALUES
(1, 1, 1, '2024-09-30 13:00', 'approved', 1, '2024-10-01 09:00', '同意调入'),
(2, 3, 6, '2024-10-10 08:00', 'rejected', 1, '2024-10-10 11:00', '材料不全'),
(3, 4, 12, '2024-10-12 14:00', 'cancelled', NULL, NULL, '本人撤销'),
(4, 6, 14, '2025-03-01 10:00', 'pending', NULL, NULL, NULL);

-- 03-11　报修记录
INSERT INTO repair (repair_id, student_id, room_id, description, request_time, repair_status) VALUES
(1, 1, 2, '窗户把手松动', '2024-09-20 11:00', 'completed'),
(2, 1, 1, '书桌抽屉卡住', '2025-02-25 08:00', 'processing'),
(3, 2, 1, '门锁转动困难', '2025-03-02 08:00', 'pending'),
(4, 4, 4, '灯管闪烁，复查后恢复', '2025-02-03 09:10', 'cancelled');

-- 03-12　卫生检查
INSERT INTO inspection (inspection_id, room_id, inspection_date, score, remarks, inspector_id) VALUES
(1, 1, '2025-03-01', 89, '桌面需整理', 1),
(2, 1, '2025-03-02', 93, '地面整洁', 1),
(3, 1, '2025-03-02', 96, '复查通过', 1),
(4, 2, '2025-03-02', 91, '注意通风', 1),
(5, 3, '2025-03-02', 95, '物品摆放整齐', 2),
(6, 4, '2025-03-02', 95, '保持良好', 2),
(7, 5, '2025-03-02', 87, '清理阳台', 3);

-- 03-13　访客登记
INSERT INTO visit (visit_id, visitor_name, student_id, arrival_time, leave_time, registrar_id) VALUES
(1, '访客甲', 1, '2025-03-01 10:00', '2025-03-01 10:30', 1),
(2, '访客乙', 3, '2025-03-02 14:00', NULL, 2);
