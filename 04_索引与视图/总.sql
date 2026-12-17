-- 请选中已建好的课程库，再执行本文件。

-- 04-01　建立索引
-- 按学生查住宿历史，按宿舍查报修进度和卫生检查日期。
CREATE INDEX idx_student_time ON stay(student_id, check_in);
CREATE INDEX idx_room_repair ON repair(room_id, repair_status);
CREATE INDEX idx_room_date ON inspection(room_id, inspection_date);

-- 04-02　当前住宿视图
-- 用左连接保留没有入住的学生。
CREATE VIEW v_current_stay AS
SELECT student.student_no, student.name, building.building_name, room.room_no,
       bed.bed_no, stay.check_in
FROM student
LEFT JOIN stay ON student.student_id = stay.active_student
LEFT JOIN bed ON stay.bed_id = bed.bed_id
LEFT JOIN room ON bed.room_id = room.room_id
LEFT JOIN building ON room.building_id = building.building_id;

-- 04-03　空床视图
-- 资源可用，而且没有在住学生，才能分配。
CREATE VIEW v_free_bed AS
SELECT bed.bed_id, building.building_name, building.gender_limit, room.room_no, bed.bed_no
FROM bed
JOIN room ON bed.room_id = room.room_id
JOIN building ON room.building_id = building.building_id
WHERE bed.bed_status = 'available'
  AND NOT EXISTS (
      SELECT 1 FROM stay WHERE active_bed = bed.bed_id
  );

-- 04-04　宿舍入住统计视图
-- 只统计可用床位。即使没有可用床位，也要显示该宿舍。
CREATE VIEW v_room_occupancy AS
SELECT building.building_name, room.room_no, room.capacity,
       COUNT(bed.bed_id) AS usable_beds,
       COUNT(stay.stay_id) AS residents,
       COUNT(bed.bed_id) - COUNT(stay.stay_id) AS free_beds
FROM room
JOIN building ON room.building_id = building.building_id
LEFT JOIN bed ON room.room_id = bed.room_id AND bed.bed_status = 'available'
LEFT JOIN stay ON bed.bed_id = stay.active_bed
GROUP BY room.room_id, building.building_name, room.room_no, room.capacity;
