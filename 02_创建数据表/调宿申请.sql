-- 请选中已建好的课程库，再执行本文件。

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
