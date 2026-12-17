-- 请选中已建好的课程库，再执行本文件。

-- 02-01　学院
CREATE TABLE college (
    college_id INT PRIMARY KEY AUTO_INCREMENT,  -- 学院编号
    college_name VARCHAR(50) NOT NULL UNIQUE,  -- 学院名称
    phone VARCHAR(20) NOT NULL,  -- 联系电话
    office VARCHAR(60) NOT NULL  -- 办公地点
);

-- 02-02　专业
CREATE TABLE major (
    major_id INT PRIMARY KEY AUTO_INCREMENT,  -- 专业编号
    major_name VARCHAR(50) NOT NULL,  -- 专业名称
    years_of_study INT NOT NULL CHECK (years_of_study BETWEEN 1 AND 8),  -- 学制
    college_id INT NOT NULL,  -- 学院编号
    UNIQUE (college_id, major_name),
    FOREIGN KEY (college_id) REFERENCES college(college_id)
);

-- 02-03　班级
CREATE TABLE classes (
    class_id INT PRIMARY KEY AUTO_INCREMENT,  -- 班级编号
    class_name VARCHAR(30) NOT NULL,  -- 班级名称
    admission_year INT NOT NULL CHECK (admission_year BETWEEN 1900 AND 2155),  -- 入学年份
    major_id INT NOT NULL,  -- 专业编号
    UNIQUE (major_id, class_name, admission_year),
    FOREIGN KEY (major_id) REFERENCES major(major_id)
);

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

-- 02-05　宿舍管理员
CREATE TABLE dorm_admin (
    admin_id INT PRIMARY KEY AUTO_INCREMENT,  -- 管理员编号
    name VARCHAR(30) NOT NULL,  -- 姓名
    phone VARCHAR(20) NOT NULL  -- 联系电话
);

-- 02-06　宿舍楼
-- 一个管理员可以负责多栋宿舍楼。
CREATE TABLE building (
    building_id INT PRIMARY KEY AUTO_INCREMENT,  -- 楼栋编号
    building_name VARCHAR(30) NOT NULL UNIQUE,  -- 楼栋名称
    gender_limit CHAR(1) NOT NULL CHECK (gender_limit IN ('男', '女')),  -- 住宿性别
    admin_id INT NOT NULL,  -- 管理员编号
    FOREIGN KEY (admin_id) REFERENCES dorm_admin(admin_id)
);

-- 02-07　宿舍
-- 不同楼栋可以有相同的房间号。
CREATE TABLE room (
    room_id INT PRIMARY KEY AUTO_INCREMENT,  -- 宿舍编号
    room_no VARCHAR(10) NOT NULL,  -- 宿舍号
    capacity INT NOT NULL CHECK (capacity > 0),  -- 核定容量
    room_type VARCHAR(20) NOT NULL,  -- 宿舍类型
    building_id INT NOT NULL,  -- 楼栋编号
    UNIQUE (building_id, room_no),
    FOREIGN KEY (building_id) REFERENCES building(building_id)
);

-- 02-08　床位
-- 资源状态表示床位能否使用，是否有人住要查入住记录。
CREATE TABLE bed (
    bed_id INT PRIMARY KEY AUTO_INCREMENT,  -- 床位编号
    bed_no VARCHAR(10) NOT NULL,  -- 床位号
    bed_status VARCHAR(16) NOT NULL DEFAULT 'available',  -- 资源状态：可用、维修、停用
    room_id INT NOT NULL,  -- 宿舍编号
    CHECK (bed_status IN ('available', 'maintenance', 'disabled')),
    UNIQUE (room_id, bed_no),
    FOREIGN KEY (room_id) REFERENCES room(room_id)
);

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

-- 02-10　调宿申请
-- 通过原入住编号可以查到学生和原床位。同一次入住只能有一份待审批申请。
CREATE TABLE transfer_request (
    request_id INT PRIMARY KEY AUTO_INCREMENT,  -- 申请编号
    original_stay_id INT NOT NULL,  -- 原入住编号
    target_bed_id INT NOT NULL,  -- 目标床位编号
    request_time DATETIME(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6),  -- 申请时间
    approval_status VARCHAR(16) NOT NULL DEFAULT 'pending',  -- 审批状态：待审批、已通过、已拒绝、已取消
    approver_id INT,  -- 审批人编号
    approval_time DATETIME(6),  -- 审批时间
    approval_note VARCHAR(100),  -- 审批意见
    pending_stay INT AS (IF(approval_status = 'pending', original_stay_id, NULL)) STORED UNIQUE,  -- 待审入住编号
    CHECK (
        (approval_status IN ('pending', 'cancelled') AND approver_id IS NULL AND approval_time IS NULL)
        OR
        (approval_status IN ('approved', 'rejected') AND approver_id IS NOT NULL
         AND approval_time IS NOT NULL AND approval_time >= request_time)
    ),
    FOREIGN KEY (original_stay_id) REFERENCES stay(stay_id),
    FOREIGN KEY (target_bed_id) REFERENCES bed(bed_id),
    FOREIGN KEY (approver_id) REFERENCES dorm_admin(admin_id)
);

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
