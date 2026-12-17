-- 请选中已建好的课程库，再执行本文件。

-- 05-05　宿舍入住率
-- 入住率按可用床数计算。例如松园一舍 101 室有 2 人、3 张可用床，入住率为 66.67%。
SELECT building_name, room_no, usable_beds, residents, free_beds,
       ROUND(residents * 100 / NULLIF(usable_beds, 0), 2) AS occupancy_pct
FROM v_room_occupancy
ORDER BY building_name, room_no;
