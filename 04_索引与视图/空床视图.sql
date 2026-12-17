-- 请选中已建好的课程库，再执行本文件。

-- 04-03　空床视图
-- 资源可用，而且没有在住学生，才能分配。
CREATE VIEW v_free_bed AS
SELECT bed.bed_id, building.building_name, building.gender_limit, room.room_no, bed.bed_no
FROM bed
JOIN room ON bed.room_id = room.room_id
JOIN building ON room.building_id = building.building_id
WHERE bed.bed_status = 'available'
  AND NOT EXISTS (
      SELECT 1 FROM stay WHERE active_bed = bed.bed_id
  );
