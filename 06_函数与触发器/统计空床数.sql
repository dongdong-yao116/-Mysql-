-- 请选中已建好的课程库，再执行本文件。

-- 06-01　统计空床数
-- 输入宿舍编号，返回可以分配的床位数。
DELIMITER $$
CREATE FUNCTION count_free_beds(p_room_id INT)
RETURNS INT
READS SQL DATA
BEGIN
    RETURN (
        SELECT COUNT(*) FROM bed
        JOIN v_free_bed ON bed.bed_id = v_free_bed.bed_id
        WHERE bed.room_id = p_room_id
    );
END$$
DELIMITER ;

SELECT count_free_beds(1) AS free_beds;
