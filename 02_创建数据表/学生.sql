-- 请选中已建好的课程库，再执行本文件。

-- 02-04　学生
-- 学生编号用于关联其他表，学号用于日常查询。
CREATE TABLE student (
    student_id INT PRIMARY KEY AUTO_INCREMENT,  -- 学生编号
    student_no VARCHAR(20) NOT NULL UNIQUE,  -- 学号
    name VARCHAR(30) NOT NULL,  -- 姓名
    gender CHAR(1) NOT NULL CHECK (gender IN ('男', '女')),  -- 性别
    phone VARCHAR(20) NOT NULL,  -- 联系电话
    class_id INT NOT NULL,  -- 班级编号
    FOREIGN KEY (class_id) REFERENCES classes(class_id)
);
