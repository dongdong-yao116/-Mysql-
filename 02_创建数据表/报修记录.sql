-- 请选中已建好的课程库，再执行本文件。

-- 02-11　报修记录
-- 保存报修发生时的宿舍，学生调宿后仍能找到原来的维修地点。
CREATE TABLE repair (
    repair_id INT PRIMARY KEY AUTO_INCREMENT,  -- 报修编号
    student_id INT NOT NULL,  -- 学生编号
    room_id INT NOT NULL,  -- 宿舍编号
    description VARCHAR(200) NOT NULL,  -- 报修内容
    request_time DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,  -- 申请时间
    repair_status VARCHAR(16) NOT NULL DEFAULT 'pending',  -- 处理状态：待处理、处理中、已完成、已取消
    CHECK (repair_status IN ('pending', 'processing', 'completed', 'cancelled')),
    FOREIGN KEY (student_id) REFERENCES student(student_id),
    FOREIGN KEY (room_id) REFERENCES room(room_id)
);
