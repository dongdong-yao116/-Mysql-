-- 请选中已建好的课程库，再执行本文件。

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
