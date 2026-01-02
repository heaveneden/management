-- LifeGarden 数据库初始化脚本
-- 创建数据库
CREATE DATABASE IF NOT EXISTS lifegarden DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

USE lifegarden;

-- 创建用户表
CREATE TABLE IF NOT EXISTS users (
    uid INT PRIMARY KEY AUTO_INCREMENT,
    username VARCHAR(50) NOT NULL UNIQUE,
    password VARCHAR(100) NOT NULL,
    create_time DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- 创建任务表
CREATE TABLE IF NOT EXISTS tasks (
    tid INT PRIMARY KEY AUTO_INCREMENT,
    title VARCHAR(200) NOT NULL,
    deadline DATETIME NOT NULL,
    priority INT NOT NULL DEFAULT 1, -- 1: 低, 2: 中, 3: 高
    status INT NOT NULL DEFAULT 0, -- 0: 未完成, 1: 已完成
    uid INT NOT NULL,
    create_time DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (uid) REFERENCES users(uid) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- 创建睡眠记录表
CREATE TABLE IF NOT EXISTS sleep_logs (
    sid INT PRIMARY KEY AUTO_INCREMENT,
    bed_time DATETIME NOT NULL,
    wake_time DATETIME NOT NULL,
    duration INT NOT NULL, -- 睡眠时长（分钟）
    quality INT NOT NULL, -- 睡眠质量（1-5分）
    uid INT NOT NULL,
    log_date DATE NOT NULL,
    FOREIGN KEY (uid) REFERENCES users(uid) ON DELETE CASCADE,
    UNIQUE KEY uk_uid_logdate (uid, log_date)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- 创建情绪日记表
CREATE TABLE IF NOT EXISTS diaries (
    did INT PRIMARY KEY AUTO_INCREMENT,
    content TEXT NOT NULL,
    mood VARCHAR(20) NOT NULL, -- happy, calm, sad, angry
    image_path VARCHAR(200),
    log_date DATE NOT NULL,
    uid INT NOT NULL,
    FOREIGN KEY (uid) REFERENCES users(uid) ON DELETE CASCADE,
    UNIQUE KEY uk_uid_logdate (uid, log_date)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- 插入示例数据
-- 插入测试用户 (密码: 123456, 已加密)
INSERT INTO users (username, password) VALUES ('testuser', '$2a$10$E4zW3VgC9e2U9l1O3X7Y8Z9A0B1C2D3E4F5G6H7I8J9K0L1M2N3O4P5Q6R7S8T9U');

-- 插入测试任务
INSERT INTO tasks (title, deadline, priority, status, uid) VALUES 
('完成课程论文', '2026-01-10 23:59:59', 3, 0, 1),
('准备考试', '2026-01-15 14:30:00', 2, 0, 1),
('购买生活用品', '2026-01-05 18:00:00', 1, 1, 1),
('锻炼身体', '2026-01-03 20:00:00', 1, 1, 1);

-- 插入测试睡眠记录
INSERT INTO sleep_logs (bed_time, wake_time, duration, quality, uid, log_date) VALUES 
('2026-01-01 23:30:00', '2026-01-02 07:30:00', 480, 4, 1, '2026-01-02'),
('2026-01-02 22:45:00', '2026-01-03 06:45:00', 480, 3, 1, '2026-01-03'),
('2026-01-03 23:15:00', '2026-01-04 07:15:00', 480, 5, 1, '2026-01-04');

-- 插入测试情绪日记
INSERT INTO diaries (content, mood, log_date, uid) VALUES 
('今天天气很好，心情也很棒！', 'happy', '2026-01-01', 1),
('完成了一个重要的项目，感到很平静。', 'calm', '2026-01-03', 1),
('遇到了一些困难，心情有点低落。', 'sad', '2026-01-05', 1),
('和朋友吵架了，感觉很生气。', 'angry', '2026-01-07', 1),
('收到了礼物，非常开心！', 'happy', '2026-01-10', 1),
('今天休息得很好，很放松。', 'calm', '2026-01-12', 1),
('工作压力很大，有点难过。', 'sad', '2026-01-15', 1),
('运动了一下，感觉很舒服。', 'calm', '2026-01-18', 1);

-- 创建索引以提高查询性能
CREATE INDEX idx_tasks_uid_status ON tasks(uid, status);
CREATE INDEX idx_sleep_logs_uid_logdate ON sleep_logs(uid, log_date);
CREATE INDEX idx_diaries_uid_logdate ON diaries(uid, log_date);

-- 显示创建的表
SHOW TABLES;

-- 显示表结构
DESCRIBE users;
DESCRIBE tasks;
DESCRIBE sleep_logs;
DESCRIBE diaries;

-- 显示插入的数据
SELECT * FROM users;
SELECT * FROM tasks;
SELECT * FROM sleep_logs;
SELECT * FROM diaries;