-- 请选中已建好的课程库，再执行本文件。

-- 08-01　入住
-- 先给林川分配松园一舍 101 室的 03 床。
CALL sp_check_in('20240009', 3);
SELECT * FROM v_current_stay WHERE student_no = '20240009';
