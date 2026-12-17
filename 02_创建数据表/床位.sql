-- 请选中已建好的课程库，再执行本文件。

-- 02-08　床位
-- 资源状态表示床位能否使用，是否有人住要查入住记录。
CREATE TABLE bed (
    bed_id INT PRIMARY KEY AUTO_INCREMENT,  -- 床位编号
    bed_no VARCHAR(10) NOT NULL,  -- 床位号
    bed_status VARCHAR(16) NOT NULL DEFAULT 'available',  -- 资源状态：可用、维修、停用
    room_id INT NOT NULL,  -- 宿舍编号
    CHECK (bed_status IN ('available', 'maintenance', 'disabled')),
    UNIQUE (room_id, bed_no),
    FOREIGN KEY (room_id) REFERENCES room(room_id)
);
