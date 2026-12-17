-- 请选中已建好的课程库，再执行本文件。

-- 05-11　未离开的访客
SELECT visit.visitor_name, student.name AS student_name, visit.arrival_time
FROM visit
JOIN student ON visit.student_id = student.student_id
WHERE visit.leave_time IS NULL;
