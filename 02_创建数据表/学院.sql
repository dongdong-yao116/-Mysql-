-- 请选中已建好的课程库，再执行本文件。

-- 02-01　学院
CREATE TABLE college (
    college_id INT PRIMARY KEY AUTO_INCREMENT,  -- 学院编号
    college_name VARCHAR(50) NOT NULL UNIQUE,  -- 学院名称
    phone VARCHAR(20) NOT NULL,  -- 联系电话
    office VARCHAR(60) NOT NULL  -- 办公地点
);
