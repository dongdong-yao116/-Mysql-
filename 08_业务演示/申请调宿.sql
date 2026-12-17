-- 请选中已建好的课程库，再执行本文件。

-- 08-03　申请调宿
-- 林川申请调到松园三舍，目标床位编号为 14。
CALL sp_apply_transfer('20240009', 14);
SELECT * FROM transfer_request WHERE approval_status = 'pending';
