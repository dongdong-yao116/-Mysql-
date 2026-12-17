-- 请选中已建好的课程库，再执行本文件。

-- 02-09　入住记录
-- 退宿时间为空表示在住。退宿后两个计算列自动变为空，原记录仍保留。
-- 两个唯一约束分别防止同一学生占两张床、同一床位住两个人。
CREATE TABLE stay (
    stay_id INT PRIMARY KEY AUTO_INCREMENT,  -- 入住编号
    student_id INT NOT NULL,  -- 学生编号
    bed_id INT NOT NULL,  -- 床位编号
    check_in DATETIME(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6),  -- 入住时间
    check_out DATETIME(6),  -- 退宿时间
    active_student INT AS (IF(check_out IS NULL, student_id, NULL)) STORED UNIQUE,  -- 在住学生
    active_bed INT AS (IF(check_out IS NULL, bed_id, NULL)) STORED UNIQUE,  -- 在用床位
    CHECK (check_out IS NULL OR check_out >= check_in),
    FOREIGN KEY (student_id) REFERENCES student(student_id),
    FOREIGN KEY (bed_id) REFERENCES bed(bed_id)
);
