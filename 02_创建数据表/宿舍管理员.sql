-- 请选中已建好的课程库，再执行本文件。

-- 02-05　宿舍管理员
CREATE TABLE dorm_admin (
    admin_id INT PRIMARY KEY AUTO_INCREMENT,  -- 管理员编号
    name VARCHAR(30) NOT NULL,  -- 姓名
    phone VARCHAR(20) NOT NULL  -- 联系电话
);
