-- 请选中已建好的课程库，再执行本文件。

-- 05-01　学生基本信息
SELECT student.student_no, student.name, student.gender, college.college_name, major.major_name, classes.class_name
FROM student
JOIN classes ON student.class_id = classes.class_id
JOIN major ON classes.major_id = major.major_id
JOIN college ON major.college_id = college.college_id
ORDER BY student.student_no;

-- 05-02　学生住宿名单
-- 共 12 名学生，未入住的学生没有楼栋和床位信息。
SELECT * FROM v_current_stay ORDER BY student_no;

-- 05-03　未入住学生
SELECT student_no, name FROM v_current_stay
WHERE check_in IS NULL
ORDER BY student_no;

-- 05-04　查询空床
-- 初始有 6 张可以分配的床。
SELECT * FROM v_free_bed ORDER BY bed_id;

-- 05-05　宿舍入住率
-- 入住率按可用床数计算。例如松园一舍 101 室有 2 人、3 张可用床，入住率为 66.67%。
SELECT building_name, room_no, usable_beds, residents, free_beds,
       ROUND(residents * 100 / NULLIF(usable_beds, 0), 2) AS occupancy_pct
FROM v_room_occupancy
ORDER BY building_name, room_no;

-- 05-06　楼栋入住人数
SELECT building_name, SUM(residents) AS total_residents, SUM(free_beds) AS remaining_beds
FROM v_room_occupancy
GROUP BY building_name;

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

-- 05-08　调宿申请明细
SELECT student.name, stay.bed_id AS original_bed_id, transfer_request.target_bed_id,
       transfer_request.approval_status, dorm_admin.name AS approver
FROM transfer_request
JOIN stay ON transfer_request.original_stay_id = stay.stay_id
JOIN student ON stay.student_id = student.student_id
LEFT JOIN dorm_admin ON transfer_request.approver_id = dorm_admin.admin_id
ORDER BY transfer_request.request_id;

-- 05-09　报修次数统计
-- 找出至少报修两次的宿舍。
SELECT building.building_name, room.room_no, COUNT(*) AS repair_count
FROM repair
JOIN room ON repair.room_id = room.room_id
JOIN building ON room.building_id = building.building_id
GROUP BY building.building_name, room.room_no
HAVING COUNT(*) >= 2;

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

-- 05-11　未离开的访客
SELECT visit.visitor_name, student.name AS student_name, visit.arrival_time
FROM visit
JOIN student ON visit.student_id = student.student_id
WHERE visit.leave_time IS NULL;
