-- 请选中已建好的课程库，再执行本文件。

-- 08-07　退宿
-- 退宿后当前床位为空，历史里仍能查到两段住宿记录。
CALL sp_check_out('20240009');
SELECT * FROM v_current_stay WHERE student_no = '20240009';
SELECT stay_id, bed_id, check_in, check_out
FROM stay WHERE student_id = 9 ORDER BY stay_id;
