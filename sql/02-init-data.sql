-- =====================================================
-- 华为ICT智慧实训平台 - 初始化数据脚本
-- =====================================================

USE `huawei_ict`;

-- 默认管理员账号(密码: 123456 -> BCrypt加密)
INSERT IGNORE INTO `users` (`username`, `password`, `name`, `role`, `student_id`, `status`) VALUES
('guanli', '$2a$10$tUd4j.kzXxJ0L/6Fw8AKheQ0ma1f/v1Ho057YgMmluyuf32CASlHW', '管理员', 'ADMIN', 'ADMIN001', 'NORMAL'),
('xuesheng', '$2a$10$tUd4j.kzXxJ0L/6Fw8AKheQ0ma1f/v1Ho057YgMmluyuf32CASlHW', '学生用户', 'STUDENT', 'ICT2024001', 'NORMAL'),
('laoshi', '$2a$10$tUd4j.kzXxJ0L/6Fw8AKheQ0ma1f/v1Ho057YgMmluyuf32CASlHW', '王老师', 'TEACHER', 'TCH2024001', 'NORMAL');

-- 样例用户
INSERT IGNORE INTO `users` (`username`, `password`, `name`, `role`, `student_id`, `certification_level`, `status`) VALUES
('zhangsan', '$2a$10$tUd4j.kzXxJ0L/6Fw8AKheQ0ma1f/v1Ho057YgMmluyuf32CASlHW', '张同学', 'STUDENT', 'ICT2024002', 'HCIA', 'NORMAL'),
('lisi', '$2a$10$tUd4j.kzXxJ0L/6Fw8AKheQ0ma1f/v1Ho057YgMmluyuf32CASlHW', '李同学', 'STUDENT', 'ICT2024003', 'HCIP', 'NORMAL'),
('zhaowu', '$2a$10$tUd4j.kzXxJ0L/6Fw8AKheQ0ma1f/v1Ho057YgMmluyuf32CASlHW', '赵同学', 'STUDENT', 'ICT2024004', NULL, 'PENDING');

-- 课程
INSERT IGNORE INTO `courses` (`name`, `description`, `category`, `image_url`, `total_chapters`, `total_hours`, `student_count`, `status`) VALUES
('HCIA-Datacom 基础认证', '数据通信基础，网络工程师入门必学', 'HCIA', 'https://img.alicdn.com/imgextra/i2/O1CN01QeJFdg1YcCZ7XeVDK_!!6000000003069-2.png', 8, 32, 128, 'PUBLISHED'),
('HCIP-Datacom 高级认证', '高级路由交换，企业网络实战', 'HCIP', 'https://img.alicdn.com/imgextra/i4/O1CN01ZJQzfT1YcCZ8WqXyG_!!6000000003069-2.png', 10, 48, 256, 'PUBLISHED'),
('HCIE-Datacom 专家认证', '顶级网络专家认证，面试+实验', 'HCIE', 'https://cdn-icons-png.flaticon.com/512/2103/2103655.png', 12, 56, 89, 'PUBLISHED'),
('华为云计算 HCIA-Cloud', '云计算基础架构与华为云解决方案', 'Cloud', 'https://cdn-icons-png.flaticon.com/512/4149/4149643.png', 6, 24, 312, 'PUBLISHED'),
('华为大数据 HCIA-Big Data', '大数据采集、存储与分析技术', 'BigData', 'https://cdn-icons-png.flaticon.com/512/2092/2092562.png', 7, 28, 176, 'PUBLISHED'),
('华为人工智能 HCIA-AI', '机器学习、深度学习与华为昇腾', 'AI', 'https://cdn-icons-png.flaticon.com/512/3502/3502686.png', 9, 36, 203, 'PENDING');

-- 课程章节
INSERT IGNORE INTO `course_chapters` (`course_id`, `name`, `sort_order`) VALUES
(1, '网络基础概念', 1), (1, 'IP地址与子网划分', 2), (1, '路由协议基础', 3), (1, '交换机原理', 4), (1, 'VLAN技术', 5), (1, 'STP协议', 6), (1, '静态路由配置', 7), (1, '网络故障排查', 8),
(2, 'OSPF协议详解', 1), (2, 'BGP基础', 2), (2, 'IS-IS协议', 3), (2, '多生成树协议', 4), (2, 'VRRP技术', 5), (2, 'MPLS基础', 6), (2, '组播技术', 7), (2, 'QoS策略', 8), (2, '网络虚拟化', 9), (2, 'SDN与NFV', 10);

-- 用户课程关联
INSERT IGNORE INTO `user_courses` (`user_id`, `course_id`, `progress`, `status`) VALUES
(2, 1, 68, 'IN_PROGRESS'),
(2, 2, 0, 'NOT_STARTED'),
(2, 4, 45, 'IN_PROGRESS'),
(3, 1, 85, 'IN_PROGRESS'),
(3, 4, 60, 'IN_PROGRESS'),
(4, 1, 25, 'IN_PROGRESS');

-- 题库/考试
INSERT IGNORE INTO `exams` (`title`, `category`, `question_count`, `user_id`, `status`) VALUES
('HCIA-Datacom 模拟卷（一）', 'HCIA', 50, 2, 'COMPLETED'),
('HCIA-Datacom 模拟卷（二）', 'HCIA', 50, 2, 'IN_PROGRESS'),
('HCIP-Datacom 模拟卷（一）', 'HCIP', 60, 2, 'NOT_STARTED'),
('HCIE 实验模拟题', 'HCIE', 30, 2, 'NOT_STARTED'),
('HCIA-Cloud 云计算基础', 'Cloud', 60, NULL, 'NOT_STARTED'),
('HCIA-Security 安全基础', 'AI', 40, NULL, 'NOT_STARTED');

-- 题目 (HCIA-Datacom 模拟卷一部分)
INSERT IGNORE INTO `questions` (`exam_id`, `content`, `options`, `answer`, `type`) VALUES
(1, 'OSPF协议中，Router ID的选举规则是什么？', '{"A":"最大的Loopback接口IP","B":"最大的物理接口IP","C":"手动配置优先，其次最大Loopback IP，再其次最大物理接口IP","D":"最小的物理接口IP"}', 'C', 'SINGLE'),
(1, '以下哪个VLAN ID范围是正常的？', '{"A":"0-1005","B":"1-4094","C":"0-4095","D":"1006-4094"}', 'B', 'SINGLE'),
(1, 'STP协议中，根桥的选举依据是什么？', '{"A":"最小的MAC地址","B":"最大的Bridge ID","C":"最小的Bridge ID","D":"最大的MAC地址"}', 'C', 'SINGLE'),
(1, '在华为设备上，查看路由表的命令是？', '{"A":"display ip routing-table","B":"show ip route","C":"display route-table","D":"show routing-table"}', 'A', 'SINGLE'),
(1, 'VLAN的主要作用是什么？', '{"A":"提高网络速度","B":"隔离广播域","C":"提高安全性","D":"B和C都是"}', 'D', 'SINGLE');

-- 答题记录
INSERT IGNORE INTO `question_records` (`user_id`, `question_id`, `answer`, `is_correct`) VALUES
(2, 1, 'C', 1), (2, 2, 'B', 1), (2, 3, 'C', 1), (2, 4, 'A', 1), (2, 5, 'D', 1);

-- 实验
INSERT IGNORE INTO `labs` (`name`, `type`, `difficulty`, `description`, `status`) VALUES
('华为云ECS服务器部署实战', '云计算', '初级', '学习如何创建和配置华为云ECS实例，部署Web应用', 'IDLE'),
('VPC虚拟私有云网络配置', '网络', '中级', '掌握VPC网络规划、子网划分和安全组配置', 'IDLE'),
('对象存储OBS实战应用', '存储', '初级', '使用OBS SDK进行对象存储的上传下载管理', 'IDLE'),
('RDS关系型数据库部署', '数据库', '中级', '在华为云上创建和配置RDS MySQL数据库', 'IDLE'),
('CCE容器引擎Kubernetes实战', '容器', '高级', '使用华为云CCE服务部署和管理Kubernetes集群', 'IDLE');

-- 实验实例
INSERT IGNORE INTO `lab_instances` (`lab_id`, `user_id`, `status`, `resources`) VALUES
(1, 2, 'COMPLETED', '2 vCPU / 4GB'),
(2, 2, 'RUNNING', '1 vCPU / 2GB');

-- 竞赛
INSERT IGNORE INTO `competitions` (`name`, `track`, `registration_count`, `status`, `deadline`, `competition_date`, `description`) VALUES
('2024华为ICT大赛-网络赛道', '网络', 256, 'OPEN', '2024-07-15', '2024-08-20', '华为ICT大赛网络赛道，考察路由交换、网络安全等知识'),
('2024华为ICT大赛-云计算赛道', '云计算', 128, 'OPEN', '2024-07-15', '2024-08-20', '华为ICT大赛云计算赛道，考察云计算架构与运维'),
('2024华为ICT大赛-大数据赛道', '大数据', 86, 'OPEN', '2024-07-10', '2024-08-20', '华为ICT大赛大数据赛道，考察大数据采集与分析'),
('校内技能竞赛-路由交换', '网络', 86, 'ONGOING', '2024-06-10', '2024-06-15', '校内路由交换技能竞赛'),
('2023华为ICT大赛', '综合', 392, 'CLOSED', '2023-11-30', '2023-12-10', '2023年华为ICT大赛');

-- 职位
INSERT IGNORE INTO `jobs` (`title`, `company`, `salary`, `location`, `experience`, `education`, `description`, `status`) VALUES
('华为云解决方案工程师', '华为技术有限公司', '15-25K·13薪', '深圳', '3-5年', '本科', '负责华为云产品解决方案设计，要求熟悉华为云ECS、OBS、VPC等产品', 'ACTIVE'),
('数据通信网络工程师', '中软国际', '10-18K·14薪', '北京', '1-3年', '本科', '负责企业网络规划与设计，要求掌握路由器交换机配置，有HCIA认证优先', 'ACTIVE'),
('云计算运维工程师', '软通动力', '18-28K·13薪', '杭州', '3-5年', '本科', '负责华为云Stack私有云运维，要求熟悉OpenStack、Kubernetes', 'ACTIVE'),
('网络安全工程师', '深信服科技', '12-20K', '深圳', '1-3年', '本科', '负责网络安全方案设计与实施，要求掌握网络安全基础', 'ACTIVE');

-- 通知
INSERT IGNORE INTO `notifications` (`title`, `content`, `type`, `status`) VALUES
('新用户注册审核（3人待审）', '3名新用户等待审核，请及时处理', 'SYSTEM', 'UNREAD'),
('课程内容更新提醒', 'HCIA-Datacom课程内容已更新至最新版本', 'COURSE', 'UNREAD'),
('服务器扩容已完成', '云实验室服务器已扩容完成，性能提升50%', 'SYSTEM', 'UNREAD'),
('HCIP题库同步更新', 'HCIP-Datacom题库已同步更新，新增200道真题', 'COURSE', 'UNREAD');

-- 系统设置
INSERT IGNORE INTO `system_settings` (`key`, `value`) VALUES
('platform_name', '华技云·华为ICT智慧实训平台'),
('platform_subtitle', '领先级华为ICT学院 · 岗课赛证一体化实训平台'),
('tech_support', '博赛数字科技联合共建'),
('beian_no', '鲁ICP备XXXXXXX号'),
('system_version', 'v2.0.1');

-- 学习记录
INSERT IGNORE INTO `learning_records` (`user_id`, `date`, `duration`, `focus_rate`) VALUES
(2, '2024-06-07', 120, 80),
(2, '2024-06-08', 150, 85),
(2, '2024-06-09', 100, 75),
(2, '2024-06-10', 180, 90),
(2, '2024-06-11', 130, 82),
(2, '2024-06-12', 90, 70),
(2, '2024-06-13', 60, 65);

-- 知识点掌握度
INSERT IGNORE INTO `knowledge_points` (`name`, `mastery_rate`, `user_id`) VALUES
('IP路由基础', 92, 2),
('OSPF协议', 68, 2),
('VLAN与交换', 85, 2),
('访问控制列表', 45, 2),
('NAT地址转换', 78, 2);
