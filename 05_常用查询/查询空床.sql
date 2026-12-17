-- 请选中已建好的课程库，再执行本文件。

-- 05-04　查询空床
-- 初始有 6 张可以分配的床。
SELECT * FROM v_free_bed ORDER BY bed_id;
