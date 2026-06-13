
DROP TABLE IF EXISTS `volunteer`;
CREATE TABLE `volunteer` (
                             `id` int(11) NOT NULL AUTO_INCREMENT,
                             `name` varchar(20) NOT NULL,
                             `gender` varchar(5) DEFAULT NULL,
                             `address` varchar(32) DEFAULT NULL,
                             `phone` varchar(20) DEFAULT NULL,
                             `organization` varchar(100) DEFAULT NULL,
                             PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8;


INSERT INTO `volunteer` VALUES ('1', '李浩臻', '男' , '广东开平', '15007500273', '智能制造学部220722义工服务队');
INSERT INTO `volunteer` VALUES ('2', '李子耀', '男', '广东台山', '13422532950', '智能制造学部220713班义工服务队');
INSERT INTO `volunteer` VALUES ('3', '王二', '女', '广东恩平', '12121310012', '经济管理学院220102班义工服务队');
INSERT INTO `volunteer` VALUES ('4', '张三', '男', '广东鹤山', '15919669422', '智能制造学部220703班义工服务队');
INSERT INTO `volunteer` VALUES ('5', '徐四', '女',  '江门蓬江区', '13632612589', '经济管理学院220101班义工服务队');


DROP TABLE IF EXISTS `user`;
CREATE TABLE `user` (
                        `id` int(11) NOT NULL AUTO_INCREMENT,
                        `username` varchar(50) DEFAULT NULL,
                        `password` varchar(50) DEFAULT NULL,
                        PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=12 DEFAULT CHARSET=utf8;


INSERT INTO `user` VALUES ('1', 'zhangsan', '123456');
INSERT INTO `user` VALUES ('2', 'lisi', 'aaaaaa');
INSERT INTO `user` VALUES ('7', 'zhaoliu', '123456');
INSERT INTO `user` VALUES ('8', 'wangwu', '123456');
INSERT INTO `user` VALUES ('9', 'xiaoming', '123456');
INSERT INTO `user` VALUES ('10', 'admin', 'admin');
INSERT INTO `user` VALUES ('11', 'test', '123456');

-- 创建 activity 表
-- 删除表（如果存在）
DROP TABLE IF EXISTS `activity`;

-- 创建表
CREATE TABLE `activity` (
                            `id` int(11) NOT NULL AUTO_INCREMENT,
                            `name` varchar(100) NOT NULL,  -- 活动名称
                            `organization` varchar(100) NOT NULL,  -- 所属机构
                            `theme` varchar(100) DEFAULT NULL,  -- 活动主题
                            `count` int(11) NOT NULL,  -- 所需人数
                            `rcount` int(11) DEFAULT 0,  -- 报名人数，默认值为0
                            `date` datetime DEFAULT NULL,  -- 活动时间
                            `time` int(11) NOT NULL,  -- 义工时
                            PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=1 DEFAULT CHARSET=utf8;

-- 插入示例数据
INSERT INTO activity (name, organization, theme, count, rcount, date, time)
VALUES
    ('白沙社区清洁义工活动', '电子与信息工程学院青年志愿者协会', '环境保护', 15, 0, '2024-09-15 09:00', 3),  -- 3 小时义工时
    ('敬老院探访', '经济管理学院青年志愿者协会', '关爱老人', 20, 0, '2024-10-05 14:00', 4),  -- 4 小时义工时
    ('爱心义卖', '机械及其自动化工程学院青年志愿者协会', '创文活动', 20, 0, '2024-10-04 13:30', 3),  -- 3 小时义工时
    ('院楼打扫活动', '政法学院青年志愿者协会', '文明实践', 30, 0, '2024-10-13 15:00', 2);  -- 2 小时义工时


SET FOREIGN_KEY_CHECKS = 0;
-- 删除表（如果存在）
DROP TABLE IF EXISTS `volunteer_info`;
SET FOREIGN_KEY_CHECKS = 1;

-- 创建表
CREATE TABLE `volunteer_info` (
                                  `id` int(11) NOT NULL AUTO_INCREMENT,  -- 主键
                                  `username` varchar(50) NOT NULL,        -- 用户名
                                  `fname` varchar(50) NOT NULL,           -- 用户姓名
                                  `organization` varchar(100) DEFAULT NULL,  -- 所属机构
                                  `volunteer_id` varchar(20) DEFAULT NULL,   -- 义工证号，将由触发器自动生成
                                  `status` varchar(20) DEFAULT '待审核',     -- 审核状态，默认值为 '待审核'
                                  `rdate` datetime DEFAULT CURRENT_TIMESTAMP,  -- 注册时间，默认当前时间
                                  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=1 DEFAULT CHARSET=utf8;

-- 删除现有的触发器（如果存在）
DROP TRIGGER IF EXISTS `before_insert_volunteer_id`;

-- 创建触发器，在插入数据时自动生成义工证号
DELIMITER //

CREATE TRIGGER `before_insert_volunteer_id`
    BEFORE INSERT ON `volunteer_info`
    FOR EACH ROW
BEGIN
    -- 如果没有指定 volunteer_id，则自动生成一个以 '07500' 开头的18位义工证号
    IF NEW.volunteer_id IS NULL THEN
        SET NEW.volunteer_id = CONCAT('07500', LPAD(FLOOR(RAND() * 1000000000000), 13, '0'));
    END IF;
END//

DELIMITER ;

-- 插入示例数据
INSERT INTO `volunteer_info` (username, fname, organization, status)
VALUES
    ('admin', '邑大李浩臻', '电子与信息工程学院', '审核通过'),
    ('zhangsan', '张三', '机械与自动化工程学院', '审核通过');



DROP TABLE IF EXISTS user_profiles;

CREATE TABLE user_profiles (
                               id INT AUTO_INCREMENT PRIMARY KEY,
                               a_number VARCHAR(100) NOT NULL,
                               v_type VARCHAR(100) NOT NULL,
                               real_name VARCHAR(100) NOT NULL,
                               gender ENUM('男', '女') NOT NULL,
                               dob DATE NOT NULL,
                               ethnicity VARCHAR(100) NOT NULL,
                               id_type VARCHAR(100) NOT NULL,
                               id_number VARCHAR(100) NOT NULL,
                               phone VARCHAR(15) NOT NULL,
                               email VARCHAR(100) NOT NULL,
                               address VARCHAR(255) NOT NULL,
                               residential_address VARCHAR(255) NOT NULL,
                               education VARCHAR(100) NOT NULL,
                               political_status VARCHAR(100) NOT NULL
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8;


INSERT INTO user_profiles (
    a_number, v_type, real_name, gender, dob, ethnicity,
    id_type, id_number, phone, email, address,
    residential_address, education, political_status
)
VALUES (
           'admin',
           '本市户籍人员',
           '李浩臻',
           '男',
           '2002-10-08',
           '汉',
           '身份证',
           '440783200210084212',
           '15007500273',
           '2138908430@qq.com',
           '蓬江区仓后街东成社区',
           '五邑大学北区独立栋18栋111',
           '本科',
           '共青团员'
       );



SET FOREIGN_KEY_CHECKS = 0;
-- 删除表（如果存在）
DROP TABLE IF EXISTS signup;
SET FOREIGN_KEY_CHECKS = 1;

-- 创建 signup 表
CREATE TABLE signup (
                        id INT(11) NOT NULL AUTO_INCREMENT,             -- 自增主键
                        username VARCHAR(50) NOT NULL,                  -- 用户名
                        realname VARCHAR(50) NOT NULL,                  -- 用户姓名
                        organization VARCHAR(100),                      -- 所属机构
                        phone VARCHAR(20) NOT NULL,                     -- 联系方式
                        status VARCHAR(20),                              -- 报名状态
                        activity_id INT(11) NOT NULL,                   -- 活动 ID（外键）

                        PRIMARY KEY (id),                               -- 设置主键
                        INDEX idx_activity_id (activity_id),            -- 为外键列创建索引
                        UNIQUE KEY unique_user_activity (username, activity_id),  -- 添加唯一索引
                        FOREIGN KEY (activity_id) REFERENCES activity(id)
                            ON DELETE CASCADE                           -- 删除活动时级联删除相关报名
                            ON UPDATE CASCADE                           -- 更新活动 ID 时级联更新相关报名
) ENGINE=InnoDB
  DEFAULT CHARSET=utf8mb4
  COLLATE=utf8mb4_unicode_ci;
