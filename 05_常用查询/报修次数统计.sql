-- 请选中已建好的课程库，再执行本文件。

-- 05-09　报修次数统计
-- 找出至少报修两次的宿舍。
SELECT building.building_name, room.room_no, COUNT(*) AS repair_count
FROM repair
JOIN room ON repair.room_id = room.room_id
JOIN building ON room.building_id = building.building_id
GROUP BY building.building_name, room.room_no
HAVING COUNT(*) >= 2;
