-- 请选中已建好的课程库，再执行本文件。

-- 05-01　学生基本信息
SELECT student.student_no, student.name, student.gender, college.college_name, major.major_name, classes.class_name
FROM student
JOIN classes ON student.class_id = classes.class_id
JOIN major ON classes.major_id = major.major_id
JOIN college ON major.college_id = college.college_id
ORDER BY student.student_no;
