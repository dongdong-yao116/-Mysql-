-- 请选中已建好的课程库，再执行本文件。

-- 02-13　访客登记
CREATE TABLE visit (
    visit_id INT PRIMARY KEY AUTO_INCREMENT,  -- 登记编号
    visitor_name VARCHAR(30) NOT NULL,  -- 访客姓名
    student_id INT NOT NULL,  -- 被访学生编号
    arrival_time DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,  -- 来访时间
    leave_time DATETIME,  -- 离开时间
    registrar_id INT NOT NULL,  -- 登记人编号
    CHECK (leave_time IS NULL OR leave_time >= arrival_time),
    FOREIGN KEY (student_id) REFERENCES student(student_id),
    FOREIGN KEY (registrar_id) REFERENCES dorm_admin(admin_id)
);
