-- 请选中已建好的课程库，再执行本文件。

-- 02-07　宿舍
-- 不同楼栋可以有相同的房间号。
CREATE TABLE room (
    room_id INT PRIMARY KEY AUTO_INCREMENT,  -- 宿舍编号
    room_no VARCHAR(10) NOT NULL,  -- 宿舍号
    capacity INT NOT NULL CHECK (capacity > 0),  -- 核定容量
    room_type VARCHAR(20) NOT NULL,  -- 宿舍类型
    building_id INT NOT NULL,  -- 楼栋编号
    UNIQUE (building_id, room_no),
    FOREIGN KEY (building_id) REFERENCES building(building_id)
);
