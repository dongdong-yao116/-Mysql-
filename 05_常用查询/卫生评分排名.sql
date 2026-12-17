-- 请选中已建好的课程库，再执行本文件。

-- 05-10　卫生评分排名
-- 每个宿舍只取最近一次检查。同一天复查时取编号较大的一次。
SELECT building.building_name, room.room_no, h.score,
       DENSE_RANK() OVER (PARTITION BY room.building_id ORDER BY h.score DESC) AS building_rank
FROM inspection AS h
JOIN room ON h.room_id = room.room_id
JOIN building ON room.building_id = building.building_id
WHERE h.inspection_id = (
    SELECT inspection_id FROM inspection
    WHERE room_id = h.room_id
    ORDER BY inspection_date DESC, inspection_id DESC
    LIMIT 1
)
ORDER BY building.building_name, building_rank, room.room_no;
