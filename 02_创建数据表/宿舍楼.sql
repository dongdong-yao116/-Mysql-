-- 请选中已建好的课程库，再执行本文件。

-- 02-06　宿舍楼
-- 一个管理员可以负责多栋宿舍楼。
CREATE TABLE building (
    building_id INT PRIMARY KEY AUTO_INCREMENT,  -- 楼栋编号
    building_name VARCHAR(30) NOT NULL UNIQUE,  -- 楼栋名称
    gender_limit CHAR(1) NOT NULL CHECK (gender_limit IN ('男', '女')),  -- 住宿性别
    admin_id INT NOT NULL,  -- 管理员编号
    FOREIGN KEY (admin_id) REFERENCES dorm_admin(admin_id)
);
