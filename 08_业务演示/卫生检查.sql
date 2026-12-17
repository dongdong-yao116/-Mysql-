-- 请选中已建好的课程库，再执行本文件。

-- 08-06　卫生检查
INSERT INTO inspection (room_id, inspection_date, score, remarks, inspector_id)
VALUES (5, CURDATE(), 95, '地面整洁，物品摆放有序', 3);

SELECT * FROM inspection WHERE room_id = 5 ORDER BY inspection_id DESC;
