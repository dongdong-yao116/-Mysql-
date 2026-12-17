-- 请选中已建好的课程库，再执行本文件。

-- 02-02　专业
CREATE TABLE major (
    major_id INT PRIMARY KEY AUTO_INCREMENT,  -- 专业编号
    major_name VARCHAR(50) NOT NULL,  -- 专业名称
    years_of_study INT NOT NULL CHECK (years_of_study BETWEEN 1 AND 8),  -- 学制
    college_id INT NOT NULL,  -- 学院编号
    UNIQUE (college_id, major_name),
    FOREIGN KEY (college_id) REFERENCES college(college_id)
);
