-- 请选中已建好的课程库，再执行本文件。

-- 08-08　删除与回滚
-- 选中本段一起执行。临时删除一条已离开的访客记录，再回滚恢复。
START TRANSACTION;
DELETE FROM visit WHERE visit_id = 1 AND leave_time IS NOT NULL;
SELECT COUNT(*) AS after_delete FROM visit WHERE visit_id = 1;
ROLLBACK;
SELECT COUNT(*) AS after_rollback FROM visit WHERE visit_id = 1;
