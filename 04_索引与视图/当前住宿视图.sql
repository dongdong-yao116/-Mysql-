-- 请选中已建好的课程库，再执行本文件。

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
