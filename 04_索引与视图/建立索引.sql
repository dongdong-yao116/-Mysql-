-- 请选中已建好的课程库，再执行本文件。

-- 04-01　建立索引
-- 按学生查住宿历史，按宿舍查报修进度和卫生检查日期。
CREATE INDEX idx_student_time ON stay(student_id, check_in);
CREATE INDEX idx_room_repair ON repair(room_id, repair_status);
CREATE INDEX idx_room_date ON inspection(room_id, inspection_date);
