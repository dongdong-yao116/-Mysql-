-- 请选中已建好的课程库，再执行本文件。

-- 05-03　未入住学生
SELECT student_no, name FROM v_current_stay
WHERE check_in IS NULL
ORDER BY student_no;
