-- 请选中已建好的课程库，再执行本文件。

-- 05-07　个人住宿历史
-- 陈子安先住 102 室，后来调到 101 室。
SELECT student.name, building.building_name, room.room_no, bed.bed_no,
       stay.check_in, stay.check_out
FROM stay
JOIN student ON stay.student_id = student.student_id
JOIN bed ON stay.bed_id = bed.bed_id
JOIN room ON bed.room_id = room.room_id
JOIN building ON room.building_id = building.building_id
WHERE student.student_no = '20240001'
ORDER BY stay.check_in;
