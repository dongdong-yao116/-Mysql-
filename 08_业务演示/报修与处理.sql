-- 请选中已建好的课程库，再执行本文件。

-- 08-02　报修与处理
-- 从在住记录获取报修地点。
INSERT INTO repair (student_id, room_id, description)
SELECT student.student_id, bed.room_id, '门把手松动'
FROM student
JOIN stay ON student.student_id = stay.active_student
JOIN bed ON stay.bed_id = bed.bed_id
WHERE student.student_no = '20240009';

SET @repair_id = LAST_INSERT_ID();
UPDATE repair SET repair_status = 'processing' WHERE repair_id = @repair_id;
UPDATE repair SET repair_status = 'completed' WHERE repair_id = @repair_id;
SELECT * FROM repair WHERE repair_id = @repair_id;
