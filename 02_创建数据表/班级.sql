-- 请选中已建好的课程库，再执行本文件。

-- 02-03　班级
CREATE TABLE classes (
    class_id INT PRIMARY KEY AUTO_INCREMENT,  -- 班级编号
    class_name VARCHAR(30) NOT NULL,  -- 班级名称
    admission_year INT NOT NULL CHECK (admission_year BETWEEN 1900 AND 2155),  -- 入学年份
    major_id INT NOT NULL,  -- 专业编号
    UNIQUE (major_id, class_name, admission_year),
    FOREIGN KEY (major_id) REFERENCES major(major_id)
);
