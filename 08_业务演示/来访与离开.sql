-- 请选中已建好的课程库，再执行本文件。

-- 08-05　来访与离开
INSERT INTO visit (visitor_name, student_id, registrar_id)
VALUES ('访客丙', 9, 3);

SET @visit_id = LAST_INSERT_ID();
UPDATE visit SET leave_time = NOW() WHERE visit_id = @visit_id;
SELECT * FROM visit WHERE visit_id = @visit_id;
