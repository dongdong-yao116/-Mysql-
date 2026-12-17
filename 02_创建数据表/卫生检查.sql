-- 请选中已建好的课程库，再执行本文件。

-- 02-12　卫生检查
CREATE TABLE inspection (
    inspection_id INT PRIMARY KEY AUTO_INCREMENT,  -- 检查编号
    room_id INT NOT NULL,  -- 宿舍编号
    inspection_date DATE NOT NULL,  -- 检查日期
    score DECIMAL(5,2) NOT NULL CHECK (score BETWEEN 0 AND 100),  -- 卫生评分
    remarks VARCHAR(100) NOT NULL,  -- 检查结果
    inspector_id INT NOT NULL,  -- 检查人编号
    FOREIGN KEY (room_id) REFERENCES room(room_id),
    FOREIGN KEY (inspector_id) REFERENCES dorm_admin(admin_id)
);
