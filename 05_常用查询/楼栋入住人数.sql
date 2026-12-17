-- 请选中已建好的课程库，再执行本文件。

-- 05-06　楼栋入住人数
SELECT building_name, SUM(residents) AS total_residents, SUM(free_beds) AS remaining_beds
FROM v_room_occupancy
GROUP BY building_name;
