/*
 Navicat Premium Data Transfer

 Source Server         : mysql
 Source Server Type    : MySQL
 Source Server Version : 80041 (8.0.41)
 Source Host           : localhost:3306
 Source Schema         : housekeeping_db

 Target Server Type    : MySQL
 Target Server Version : 80041 (8.0.41)
 File Encoding         : 65001

 Date: 10/07/2025 17:53:34
*/

SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

-- ----------------------------
-- Table structure for a_i_chat
-- ----------------------------
DROP TABLE IF EXISTS `a_i_chat`;
CREATE TABLE `a_i_chat`  (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `user_id` bigint NOT NULL COMMENT '用户ID',
  `session_id` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '会话ID',
  `content` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '消息内容',
  `is_user` tinyint NOT NULL DEFAULT 1 COMMENT '是否用户消息：0-否，1-是',
  `status` tinyint NOT NULL DEFAULT 1 COMMENT '消息状态：0-发送中，1-发送成功，2-发送失败',
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `idx_user_session`(`user_id` ASC, `session_id` ASC) USING BTREE,
  INDEX `idx_created_at`(`created_at` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 77 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '聊天消息表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of a_i_chat
-- ----------------------------
INSERT INTO `a_i_chat` VALUES (73, 5, '5a1e972c-de5a-4767-a6f9-67db18dd7435', '你好', 1, 1, '2025-05-28 11:55:41', '2025-05-28 11:55:41');
INSERT INTO `a_i_chat` VALUES (74, 5, '5a1e972c-de5a-4767-a6f9-67db18dd7435', '你好！很高兴为你提供家政服务方面的帮助。请问有什么具体的问题或者需要了解的服务项目呢？我会尽力为你解答。', 0, 1, '2025-05-28 11:55:42', '2025-05-28 11:55:42');
INSERT INTO `a_i_chat` VALUES (75, 5, '5212c68a-4a4f-4d50-a786-2269712cf97a', '介绍一下月嫂吧', 1, 1, '2025-05-28 11:55:52', '2025-05-28 11:55:52');
INSERT INTO `a_i_chat` VALUES (76, 5, '5212c68a-4a4f-4d50-a786-2269712cf97a', '月嫂，也称为母婴护理师，是专门负责新生儿和产妇护理的专业人员。她们通常接受过专业的培训，包括新生儿护理、母乳喂养指导、产后恢复训练等。月嫂的工作不仅仅是照顾新生儿和产妇，还包括提供育儿建议、营养餐制作、家庭卫生清洁等服务。\n\n月嫂的主要职责包括：\n\n1. 新生儿护理：包括喂养、换尿布、洗澡、抚触等。\n2. 产妇护理：帮助产妇进行产后恢复训练，如腹部恢复操、骨盆底肌锻炼等。\n3. 育儿咨询：为新生儿和产妇提供育儿建议，如如何正确抱孩子、如何安抚哭闹的婴儿等。\n4. 营养餐制作：根据产妇和新生儿的身体状况，制定合适的饮食计划。\n5. 家庭卫生清洁：保持家庭环境的清洁卫生，预防疾病传播。\n6. 协助处理突发情况：如新生儿突发病症、产妇身体不适等。\n\n月嫂的服务时长通常为一个月，但具体时长可以根据客户的需求和家庭的实际情况进行调整。在选择月嫂时，客户应考虑其专业背景、工作经验、服务态度等因素，以确保得到高质量的服务。', 0, 1, '2025-05-28 11:55:57', '2025-05-28 11:55:57');

-- ----------------------------
-- Table structure for banner
-- ----------------------------
DROP TABLE IF EXISTS `banner`;
CREATE TABLE `banner`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `title` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '轮播图标题',
  `image_url` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '图片URL',
  `description` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '图片描述',
  `tag` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '标签（如：新人专享、热门活动、限时特惠等）',
  `status` tinyint(1) NULL DEFAULT 1 COMMENT '状态（0-禁用，1-启用）',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 5 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '首页轮播图表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of banner
-- ----------------------------
INSERT INTO `banner` VALUES (1, '春节特惠活动', '/img/1740146308760.jpeg', '春节期间家政服务特惠，全场8折起', '限时特惠', 1, '2025-02-21 21:41:50', '2025-02-21 21:41:50');
INSERT INTO `banner` VALUES (2, '新人专享福利', '/img/1740146318415.jpeg', '新用户注册即送100元优惠券', '新人专享', 1, '2025-02-21 21:41:50', '2025-02-21 21:41:50');
INSERT INTO `banner` VALUES (3, '金牌月嫂推荐', '/img/1740146328774.jpg', '经验丰富的金牌月嫂团队', '热门服务', 1, '2025-02-21 21:41:50', '2025-02-21 21:41:50');
INSERT INTO `banner` VALUES (4, '家政保洁特惠', '/img/1740146340566.jpeg', '专业保洁服务，立减30元', '促销活动', 1, '2025-02-21 21:41:50', '2025-02-21 21:41:50');

-- ----------------------------
-- Table structure for browse_history
-- ----------------------------
DROP TABLE IF EXISTS `browse_history`;
CREATE TABLE `browse_history`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '浏览ID',
  `user_id` bigint NOT NULL COMMENT '用户ID',
  `service_id` bigint NOT NULL COMMENT '服务ID',
  `last_browse_time` datetime NULL DEFAULT CURRENT_TIMESTAMP COMMENT '浏览时间',
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `idx_user_id`(`user_id` ASC) USING BTREE,
  INDEX `idx_browse_time`(`last_browse_time` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 18 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '浏览历史表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of browse_history
-- ----------------------------
INSERT INTO `browse_history` VALUES (12, 5, 1, '2025-07-10 17:49:17');
INSERT INTO `browse_history` VALUES (13, 5, 2, '2025-07-09 21:56:16');
INSERT INTO `browse_history` VALUES (14, 5, 15, '2025-05-09 23:47:00');
INSERT INTO `browse_history` VALUES (15, 5, 6, '2025-05-13 15:10:34');
INSERT INTO `browse_history` VALUES (16, 5, 4, '2025-05-28 14:41:20');
INSERT INTO `browse_history` VALUES (17, 5, 3, '2025-07-09 21:54:12');

-- ----------------------------
-- Table structure for chat_message
-- ----------------------------
DROP TABLE IF EXISTS `chat_message`;
CREATE TABLE `chat_message`  (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `session_id` bigint NOT NULL COMMENT '会话ID',
  `sender_id` bigint NOT NULL COMMENT '发送者ID',
  `receiver_id` bigint NOT NULL COMMENT '接收者ID',
  `content` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '消息内容',
  `read_status` tinyint NULL DEFAULT 0 COMMENT '读取状态：0-未读，1-已读',
  `message_type` tinyint NULL DEFAULT 1 COMMENT '消息类型：1-文本，2-图片，3-系统消息',
  `create_time` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `is_deleted` tinyint NULL DEFAULT 0,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `idx_session_time`(`session_id` ASC, `create_time` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 32 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of chat_message
-- ----------------------------
INSERT INTO `chat_message` VALUES (30, 12, 5, 12, '你好！', 1, 1, '2025-05-28 23:48:36', 0);
INSERT INTO `chat_message` VALUES (31, 12, 12, 5, '你好！', 1, 1, '2025-05-28 23:50:16', 0);

-- ----------------------------
-- Table structure for chat_session
-- ----------------------------
DROP TABLE IF EXISTS `chat_session`;
CREATE TABLE `chat_session`  (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `user_id` bigint NOT NULL COMMENT '普通用户ID',
  `staff_id` bigint NOT NULL COMMENT '服务人员ID',
  `last_message` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '最后一条消息内容',
  `unread_count` int NULL DEFAULT 0 COMMENT '未读消息数',
  `last_sender_id` bigint NULL DEFAULT NULL COMMENT '最后发送消息的用户ID',
  `last_message_time` datetime NULL DEFAULT NULL COMMENT '最后消息时间',
  `create_time` datetime NULL DEFAULT CURRENT_TIMESTAMP,
  `update_time` datetime NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `is_deleted` tinyint NULL DEFAULT 0,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `idx_user_staff`(`user_id` ASC, `staff_id` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 14 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of chat_session
-- ----------------------------
INSERT INTO `chat_session` VALUES (11, 5, 12, NULL, 0, NULL, NULL, '2025-05-28 23:48:33', '2025-05-28 23:48:33', 0);
INSERT INTO `chat_session` VALUES (12, 5, 3, '你好！', 0, 12, '2025-05-28 23:50:16', '2025-05-28 23:48:36', '2025-05-28 23:50:16', 0);
INSERT INTO `chat_session` VALUES (13, 5, 10, NULL, 0, NULL, NULL, '2025-05-28 23:50:32', '2025-05-28 23:50:32', 0);

-- ----------------------------
-- Table structure for service_category
-- ----------------------------
DROP TABLE IF EXISTS `service_category`;
CREATE TABLE `service_category`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '类别ID',
  `category_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '类别名称',
  `parent_id` bigint NULL DEFAULT NULL COMMENT '父类别ID',
  `description` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '描述',
  `icon` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '图标URL',
  `sort_num` int NULL DEFAULT 1 COMMENT '排序号',
  `status` tinyint NULL DEFAULT 1 COMMENT '状态(0:禁用,1:正常)',
  `create_time` datetime NULL DEFAULT CURRENT_TIMESTAMP,
  `update_time` datetime NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `is_deleted` tinyint NULL DEFAULT 0 COMMENT '是否删除(0:未删除,1:已删除)',
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `idx_parent_id`(`parent_id` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 31 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '服务类别表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of service_category
-- ----------------------------
INSERT INTO `service_category` VALUES (1, '家政服务', NULL, '各类家政服务', 'House', 1, 1, '2025-02-21 14:42:47', '2025-02-21 14:42:47', 0);
INSERT INTO `service_category` VALUES (2, '保洁服务', 1, '日常保洁、深度保洁等', 'Brush', 1, 1, '2025-02-21 14:42:47', '2025-02-21 14:42:47', 0);
INSERT INTO `service_category` VALUES (3, '护理服务', 1, '专业护工服务', 'FirstAidKit', 2, 1, '2025-02-21 14:42:47', '2025-02-21 14:42:47', 0);
INSERT INTO `service_category` VALUES (4, '母婴服务', 1, '月嫂、育儿嫂服务', 'Present', 3, 1, '2025-02-21 14:42:47', '2025-02-21 14:42:47', 0);
INSERT INTO `service_category` VALUES (5, '保姆服务', 1, '专业保姆服务', 'User', 4, 1, '2025-02-21 14:42:47', '2025-02-21 14:42:47', 0);
INSERT INTO `service_category` VALUES (6, '维修服务', 1, '家电维修、管道维修等', 'Tools', 5, 1, '2025-02-21 14:42:47', '2025-02-21 14:42:47', 0);
INSERT INTO `service_category` VALUES (7, '搬家服务', 1, '居民搬家、公司搬迁等', 'Van', 6, 1, '2025-02-21 14:42:47', '2025-02-21 14:42:47', 0);
INSERT INTO `service_category` VALUES (8, '教育培训', NULL, '各类教育培训服务1', 'Reading', 2, 1, '2025-02-21 14:42:47', '2025-02-21 14:42:47', 0);
INSERT INTO `service_category` VALUES (9, '课业辅导', 8, '中小学各科目辅导', 'Edit', 1, 1, '2025-02-21 14:42:47', '2025-02-21 14:42:47', 0);
INSERT INTO `service_category` VALUES (10, '艺术培训', 8, '音乐、美术等艺术培训', 'Brush', 2, 1, '2025-02-21 14:42:47', '2025-02-21 14:42:47', 0);
INSERT INTO `service_category` VALUES (11, '语言培训', 8, '英语、日语等语言培训', 'ChatLineRound', 3, 1, '2025-02-21 14:42:47', '2025-02-21 14:42:47', 0);
INSERT INTO `service_category` VALUES (12, '早教服务', 8, '0-6岁早期教育', 'School', 4, 1, '2025-02-21 14:42:47', '2025-02-21 14:42:47', 0);
INSERT INTO `service_category` VALUES (13, '特长培训', 8, '书法、棋艺等特长培训', 'Medal', 5, 1, '2025-02-21 14:42:47', '2025-02-21 14:42:47', 0);
INSERT INTO `service_category` VALUES (14, '健康养生', NULL, '各类健康养生服务', 'Chicken', 3, 1, '2025-02-21 14:42:47', '2025-02-21 14:42:47', 0);
INSERT INTO `service_category` VALUES (15, '营养咨询', 14, '专业营养师咨询服务', 'Apple', 1, 1, '2025-02-21 14:42:47', '2025-02-21 14:42:47', 0);
INSERT INTO `service_category` VALUES (16, '康复理疗', 14, '专业康复理疗服务', 'FirstAidKit', 2, 1, '2025-02-21 14:42:47', '2025-02-21 14:42:47', 0);
INSERT INTO `service_category` VALUES (17, '中医养生', 14, '中医推拿、艾灸等服务', 'MagicStick', 3, 1, '2025-02-21 14:42:47', '2025-02-21 14:42:47', 0);
INSERT INTO `service_category` VALUES (18, '健康管理', 14, '私人健康管理服务', 'User', 4, 1, '2025-02-21 14:42:47', '2025-02-21 14:42:47', 0);
INSERT INTO `service_category` VALUES (19, '运动指导', 14, '私人运动教练服务', 'Position', 5, 1, '2025-02-21 14:42:47', '2025-02-21 14:42:47', 0);
INSERT INTO `service_category` VALUES (20, '家装服务', NULL, '各类家装装修服务', 'HomeFilled', 4, 1, '2025-02-21 14:42:47', '2025-02-21 14:42:47', 0);
INSERT INTO `service_category` VALUES (21, '室内设计', 20, '室内装修设计服务', 'Crop', 1, 1, '2025-02-21 14:42:47', '2025-02-21 14:42:47', 0);
INSERT INTO `service_category` VALUES (22, '水电安装', 20, '水电线路安装维修', 'Lightning', 2, 1, '2025-02-21 14:42:47', '2025-02-21 14:42:47', 0);
INSERT INTO `service_category` VALUES (23, '木工服务', 20, '木工制作安装服务', 'ScaleToOriginal', 3, 1, '2025-02-21 14:42:47', '2025-02-21 14:42:47', 0);
INSERT INTO `service_category` VALUES (24, '油漆服务', 20, '室内外油漆服务', 'Brush', 4, 1, '2025-02-21 14:42:47', '2025-02-21 14:42:47', 0);
INSERT INTO `service_category` VALUES (25, '瓦工服务', 20, '泥瓦工贴砖服务', 'Stamp', 5, 1, '2025-02-21 14:42:47', '2025-02-21 14:42:47', 0);
INSERT INTO `service_category` VALUES (26, '家具安装', 20, '家具组装维修服务', 'Files', 6, 1, '2025-02-21 14:42:47', '2025-02-21 14:42:47', 0);
INSERT INTO `service_category` VALUES (27, '11111', NULL, '111', 'Burger', 1, 1, NULL, NULL, 1);
INSERT INTO `service_category` VALUES (28, '11111111', NULL, '', '', 1, 1, NULL, NULL, 1);
INSERT INTO `service_category` VALUES (29, '11111', 28, '', '', 1, 1, NULL, NULL, 1);
INSERT INTO `service_category` VALUES (30, '11111111', 28, '', '', 1, 1, NULL, NULL, 1);

-- ----------------------------
-- Table structure for service_item
-- ----------------------------
DROP TABLE IF EXISTS `service_item`;
CREATE TABLE `service_item`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '服务ID',
  `category_id` bigint NOT NULL COMMENT '类别ID',
  `title` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '服务标题',
  `description` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL COMMENT '服务描述',
  `price` decimal(10, 2) NOT NULL COMMENT '服务价格',
  `status` tinyint NULL DEFAULT 1 COMMENT '状态(0:下架,1:上架)',
  `create_time` datetime NULL DEFAULT CURRENT_TIMESTAMP,
  `update_time` datetime NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `is_deleted` tinyint NULL DEFAULT 0 COMMENT '是否删除(0:未删除,1:已删除)',
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `idx_category_id`(`category_id` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 31 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '服务项目表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of service_item
-- ----------------------------
INSERT INTO `service_item` VALUES (1, 2, '日常保洁', '室内日常保洁打扫，4小时起订1', 200.00, 1, '2025-02-21 14:25:07', '2025-02-21 14:25:07', 0);
INSERT INTO `service_item` VALUES (2, 2, '深度保洁', '室内深度保洁，8小时', 400.00, 1, '2025-02-21 14:25:07', NULL, 0);
INSERT INTO `service_item` VALUES (3, 2, '玻璃清洗', '专业擦玻璃服务，按面积计费', 150.00, 1, '2025-02-21 14:25:07', '2025-02-21 14:25:07', 0);
INSERT INTO `service_item` VALUES (4, 2, '油烟机清洗', '专业清洗油烟机', 300.00, 1, '2025-02-21 14:25:07', '2025-02-21 14:25:07', 0);
INSERT INTO `service_item` VALUES (5, 3, '专业护工', '专业护理服务，24小时', 500.00, 1, '2025-02-21 14:25:07', '2025-02-21 14:25:07', 0);
INSERT INTO `service_item` VALUES (6, 3, '医院陪护', '医院专业陪护服务，12小时', 300.00, 1, '2025-02-21 14:25:07', '2025-02-21 14:25:07', 0);
INSERT INTO `service_item` VALUES (7, 4, '金牌月嫂', '专业月嫂服务，26天起订', 15800.00, 1, '2025-02-21 14:25:07', '2025-02-21 14:25:07', 0);
INSERT INTO `service_item` VALUES (8, 4, '育儿嫂', '专业育儿服务，月付', 8000.00, 1, '2025-02-21 14:25:07', '2025-02-21 14:25:07', 0);
INSERT INTO `service_item` VALUES (9, 5, '住家保姆', '专业住家保姆，月付', 7000.00, 1, '2025-02-21 14:25:07', '2025-02-21 14:25:07', 0);
INSERT INTO `service_item` VALUES (10, 5, '钟点工', '小时工，4小时起订', 180.00, 1, '2025-02-21 14:25:07', '2025-02-21 14:25:07', 0);
INSERT INTO `service_item` VALUES (11, 6, '家电维修', '各类家电维修服务', 200.00, 1, '2025-02-21 14:25:07', '2025-02-21 14:25:07', 0);
INSERT INTO `service_item` VALUES (12, 7, '居民搬家', '居民搬家服务，包含打包装箱', 800.00, 1, '2025-02-21 14:25:07', '2025-02-21 14:25:07', 0);
INSERT INTO `service_item` VALUES (13, 9, '小学数学辅导', '小学数学一对一辅导，1.5小时/课', 200.00, 1, '2025-02-21 14:27:50', '2025-02-21 14:27:50', 0);
INSERT INTO `service_item` VALUES (14, 9, '初中英语辅导', '初中英语一对一辅导，1.5小时/课', 250.00, 1, '2025-02-21 14:27:50', '2025-02-21 14:27:50', 0);
INSERT INTO `service_item` VALUES (15, 10, '钢琴课程', '专业钢琴老师一对一教学，1小时/课', 300.00, 1, '2025-02-21 14:27:50', '2025-02-21 14:27:50', 0);
INSERT INTO `service_item` VALUES (16, 10, '少儿美术', '儿童美术培训，2小时/课', 180.00, 1, '2025-02-21 14:27:50', '2025-02-21 14:27:50', 0);
INSERT INTO `service_item` VALUES (17, 11, '商务英语口语', '商务英语口语培训，1.5小时/课', 280.00, 1, '2025-02-21 14:27:50', '2025-02-21 14:27:50', 0);
INSERT INTO `service_item` VALUES (18, 12, '感统训练', '婴幼儿感统训练课程，1小时/课', 260.00, 1, '2025-02-21 14:27:50', '2025-02-21 14:27:50', 0);
INSERT INTO `service_item` VALUES (19, 15, '营养方案定制', '个性化营养方案定制服务', 500.00, 1, '2025-02-21 14:27:50', '2025-02-21 14:27:50', 0);
INSERT INTO `service_item` VALUES (20, 16, '运动康复', '专业运动康复理疗，1.5小时/次', 400.00, 1, '2025-02-21 14:27:50', '2025-02-21 14:27:50', 0);
INSERT INTO `service_item` VALUES (21, 17, '中医推拿', '中医推拿保健服务，1小时/次', 280.00, 1, '2025-02-21 14:27:50', '2025-02-21 14:27:50', 0);
INSERT INTO `service_item` VALUES (22, 18, '年度健康管理', '私人年度健康管理套餐', 12800.00, 1, '2025-02-21 14:27:50', '2025-02-21 14:27:50', 0);
INSERT INTO `service_item` VALUES (23, 19, '私教课程', '私人健身教练课程，1小时/节', 350.00, 1, '2025-02-21 14:27:50', '2025-02-21 14:27:50', 0);
INSERT INTO `service_item` VALUES (24, 21, '室内设计方案', '室内装修设计方案制作', 3800.00, 1, '2025-02-21 14:27:50', '2025-02-21 14:27:50', 0);
INSERT INTO `service_item` VALUES (25, 22, '水电改造', '室内水电改造服务，按平米计价', 100.00, 1, '2025-02-21 14:27:50', '2025-02-21 14:27:50', 0);
INSERT INTO `service_item` VALUES (26, 23, '定制衣柜', '定制实木衣柜制作安装', 1200.00, 1, '2025-02-21 14:27:50', '2025-02-21 14:27:50', 0);
INSERT INTO `service_item` VALUES (27, 24, '墙面刷新', '室内墙面粉刷服务，按平米计价', 40.00, 1, '2025-02-21 14:27:50', '2025-02-21 14:27:50', 0);
INSERT INTO `service_item` VALUES (28, 25, '瓷砖铺贴', '地面墙面瓷砖铺贴，按平米计价', 80.00, 1, '2025-02-21 14:27:50', '2025-02-21 14:27:50', 0);
INSERT INTO `service_item` VALUES (29, 26, '家具组装', '各类家具组装服务，按件计价', 150.00, 1, '2025-02-21 14:27:50', '2025-02-21 14:27:50', 0);

-- ----------------------------
-- Table structure for service_order
-- ----------------------------
DROP TABLE IF EXISTS `service_order`;
CREATE TABLE `service_order`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '订单ID',
  `user_id` bigint NOT NULL COMMENT '用户ID',
  `staff_id` bigint NOT NULL COMMENT '服务人员ID',
  `service_id` bigint NOT NULL COMMENT '服务项目ID',
  `order_status` tinyint NOT NULL DEFAULT 1 COMMENT '订单状态(1:待支付,2:待接单,3:已接单,4:服务中,5:已完成,6:已取消,7:已关闭)',
  `total_amount` decimal(10, 2) NOT NULL COMMENT '订单金额',
  `cancel_reason` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '取消原因',
  `cancel_time` datetime NULL DEFAULT NULL COMMENT '取消时间',
  `complete_time` datetime NULL DEFAULT NULL COMMENT '完成时间',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '备注',
  `create_time` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `update_time` datetime NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `is_deleted` tinyint NULL DEFAULT 0 COMMENT '是否删除(0:未删除,1:已删除)',
  `service_time` datetime NULL DEFAULT NULL COMMENT '服务开始时间',
  `duration` float NULL DEFAULT NULL COMMENT '服务时长(小时)',
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `idx_user_id`(`user_id` ASC) USING BTREE,
  INDEX `idx_staff_id`(`staff_id` ASC) USING BTREE,
  INDEX `idx_service_id`(`service_id` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 121 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '服务订单表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of service_order
-- ----------------------------
INSERT INTO `service_order` VALUES (1, 1, 1, 1, 5, 200.00, NULL, NULL, '2025-02-17 14:25:51', NULL, '2025-02-16 14:25:51', '2025-02-21 21:31:34', 0, NULL, NULL);
INSERT INTO `service_order` VALUES (2, 2, 10, 2, 5, 400.00, NULL, NULL, '2025-02-19 14:25:51', NULL, '2025-02-18 14:25:51', '2025-02-21 20:36:45', 0, NULL, NULL);
INSERT INTO `service_order` VALUES (3, 1, 6, 7, 5, 800.00, NULL, NULL, '2025-02-21 18:26:16', NULL, '2025-02-21 14:25:51', '2025-02-25 10:19:08', 0, NULL, NULL);
INSERT INTO `service_order` VALUES (4, 2, 1, 1, 6, 200.00, '与用户协商一致', '2025-02-21 21:35:40', NULL, NULL, '2025-02-21 14:25:51', NULL, 0, NULL, NULL);
INSERT INTO `service_order` VALUES (5, 3, 7, 9, 5, 700.00, NULL, NULL, '2025-02-12 14:25:51', NULL, '2025-02-11 14:25:51', '2025-02-25 10:19:10', 0, NULL, NULL);
INSERT INTO `service_order` VALUES (6, 4, 8, 3, 5, 150.00, NULL, NULL, '2025-02-14 14:25:51', NULL, '2025-02-13 14:25:51', '2025-02-21 14:25:51', 0, NULL, NULL);
INSERT INTO `service_order` VALUES (7, 1, 7, 10, 5, 180.00, NULL, NULL, '2025-02-16 14:25:51', NULL, '2025-02-15 14:25:51', '2025-02-21 14:25:51', 0, NULL, NULL);
INSERT INTO `service_order` VALUES (8, 2, 1, 4, 5, 300.00, NULL, NULL, '2025-02-25 00:13:02', NULL, '2025-02-21 14:25:51', NULL, 0, NULL, NULL);
INSERT INTO `service_order` VALUES (9, 5, 2, 1, 6, 400.00, '不需要了', '2025-02-25 00:03:39', NULL, '服务时间：2025-02-27 00:00，服务时长：2小时\n联系电话：15252393509\n服务地址：江苏省淮安市\n备注：无', '2025-02-21 11:41:09', NULL, 0, NULL, NULL);
INSERT INTO `service_order` VALUES (10, 5, 1, 3, 5, 300.00, NULL, NULL, '2025-02-22 13:38:40', '{\"服务时间\":\"2025-02-27 00:00\",\"服务时长\":2,\"联系电话\":\"15252393509\",\"服务地址\":\"江苏省淮安市\",\"备注说明\":\"\",\"订单金额\":\"1000.00\"}', '2025-02-21 11:41:13', '2025-02-22 15:11:50', 0, NULL, NULL);
INSERT INTO `service_order` VALUES (11, 5, 2, 5, 6, 100.00, '不想要了', '2025-02-22 11:54:44', NULL, '{\"服务时间\":\"2025-02-27 00:00\",\"服务时长\":2,\"联系电话\":\"15252393509\",\"服务地址\":\"江苏省淮安市\",\"备注说明\":\"\",\"订单金额\":\"1000.00\"}', '2025-02-21 11:41:16', '2025-02-25 10:19:12', 0, NULL, NULL);
INSERT INTO `service_order` VALUES (12, 5, 2, 1, 2, 400.00, NULL, NULL, NULL, '{\"服务时间\":\"2025-02-26 00:00\",\"服务时长\":2,\"联系电话\":\"15252393509\",\"服务地址\":\"江苏省淮安市\",\"备注说明\":\"\",\"订单金额\":\"400.00\"}', NULL, NULL, 0, NULL, NULL);
INSERT INTO `service_order` VALUES (13, 5, 2, 1, 1, 400.00, NULL, NULL, NULL, '{\"服务时间\":\"2025-02-26 00:00\",\"服务时长\":2,\"联系电话\":\"15252393509\",\"服务地址\":\"江苏省淮安市\",\"备注说明\":\"\",\"订单金额\":\"400.00\"}', NULL, NULL, 0, NULL, NULL);
INSERT INTO `service_order` VALUES (14, 5, 2, 1, 1, 400.00, NULL, NULL, NULL, '{\"服务时间\":\"2025-02-27 00:00\",\"服务时长\":2,\"联系电话\":\"15252393509\",\"服务地址\":\"江苏省淮安市\",\"备注说明\":\"\",\"订单金额\":\"400.00\"}', NULL, NULL, 0, NULL, NULL);
INSERT INTO `service_order` VALUES (15, 5, 2, 2, 1, 800.00, NULL, NULL, NULL, '{\"服务时间\":\"2025-02-28 00:00\",\"服务时长\":2,\"联系电话\":\"15252393509\",\"服务地址\":\"江苏省淮安市\",\"备注说明\":\"\",\"订单金额\":\"800.00\"}', NULL, NULL, 0, NULL, NULL);
INSERT INTO `service_order` VALUES (16, 5, 1, 15, 2, 299.00, NULL, NULL, NULL, NULL, '2025-02-25 09:00:00', NULL, 0, NULL, NULL);
INSERT INTO `service_order` VALUES (17, 6, 2, 8, 5, 199.00, NULL, NULL, '2025-04-24 23:56:54', NULL, '2025-02-25 10:00:00', NULL, 0, NULL, NULL);
INSERT INTO `service_order` VALUES (18, 7, 3, 22, 3, 399.00, NULL, NULL, NULL, NULL, '2025-02-25 11:00:00', '2025-02-25 11:00:00', 0, NULL, NULL);
INSERT INTO `service_order` VALUES (19, 8, 4, 11, 4, 249.00, NULL, NULL, NULL, NULL, '2025-02-25 12:00:00', '2025-02-25 12:00:00', 0, NULL, NULL);
INSERT INTO `service_order` VALUES (20, 9, 1, 5, 5, 159.00, NULL, NULL, '2025-02-24 14:30:00', NULL, '2025-02-24 10:00:00', '2025-02-24 14:30:00', 0, NULL, NULL);
INSERT INTO `service_order` VALUES (21, 5, 2, 18, 5, 349.00, NULL, NULL, '2025-02-24 16:45:00', NULL, '2025-02-24 12:00:00', '2025-02-24 16:45:00', 0, NULL, NULL);
INSERT INTO `service_order` VALUES (22, 6, 3, 25, 5, 449.00, NULL, NULL, '2025-02-23 15:20:00', NULL, '2025-02-23 11:00:00', '2025-05-09 23:51:13', 1, NULL, NULL);
INSERT INTO `service_order` VALUES (23, 7, 4, 13, 5, 279.00, NULL, NULL, '2025-02-23 17:30:00', NULL, '2025-02-23 13:00:00', '2025-05-09 23:51:15', 1, NULL, NULL);
INSERT INTO `service_order` VALUES (24, 8, 1, 7, 5, 179.00, NULL, NULL, '2025-02-22 11:45:00', NULL, '2025-02-22 08:00:00', '2025-02-22 11:45:00', 0, NULL, NULL);
INSERT INTO `service_order` VALUES (25, 9, 2, 20, 5, 379.00, NULL, NULL, '2025-02-22 14:15:00', NULL, '2025-02-22 10:00:00', '2025-02-22 14:15:00', 0, NULL, NULL);
INSERT INTO `service_order` VALUES (26, 5, 3, 10, 5, 229.00, NULL, NULL, '2025-02-21 16:30:00', NULL, '2025-02-21 12:00:00', '2025-02-21 16:30:00', 0, NULL, NULL);
INSERT INTO `service_order` VALUES (27, 6, 4, 16, 5, 329.00, NULL, NULL, '2025-02-21 18:45:00', NULL, '2025-02-21 14:00:00', '2025-02-21 18:45:00', 0, NULL, NULL);
INSERT INTO `service_order` VALUES (28, 7, 1, 23, 5, 419.00, NULL, NULL, '2025-02-20 12:00:00', NULL, '2025-02-20 08:00:00', '2025-02-20 12:00:00', 0, NULL, NULL);
INSERT INTO `service_order` VALUES (29, 8, 2, 14, 5, 289.00, NULL, NULL, '2025-02-20 15:30:00', NULL, '2025-02-20 11:00:00', '2025-02-20 15:30:00', 0, NULL, NULL);
INSERT INTO `service_order` VALUES (30, 9, 3, 17, 5, 339.00, NULL, NULL, '2025-02-19 14:30:00', NULL, '2025-02-19 10:00:00', '2025-02-19 14:30:00', 0, NULL, NULL);
INSERT INTO `service_order` VALUES (31, 5, 4, 21, 5, 389.00, NULL, NULL, '2025-02-19 16:45:00', NULL, '2025-02-19 12:00:00', '2025-02-19 16:45:00', 0, NULL, NULL);
INSERT INTO `service_order` VALUES (32, 6, 1, 28, 5, 479.00, NULL, NULL, '2025-02-18 15:20:00', NULL, '2025-02-18 11:00:00', '2025-02-18 15:20:00', 0, NULL, NULL);
INSERT INTO `service_order` VALUES (33, 7, 2, 12, 5, 259.00, NULL, NULL, '2025-02-18 17:30:00', NULL, '2025-02-18 13:00:00', '2025-02-18 17:30:00', 0, NULL, NULL);
INSERT INTO `service_order` VALUES (34, 8, 3, 19, 5, 369.00, NULL, NULL, '2025-02-17 11:45:00', NULL, '2025-02-17 08:00:00', '2025-02-17 11:45:00', 0, NULL, NULL);
INSERT INTO `service_order` VALUES (35, 9, 4, 26, 5, 459.00, NULL, NULL, '2025-02-17 14:15:00', NULL, '2025-02-17 10:00:00', '2025-02-17 14:15:00', 0, NULL, NULL);
INSERT INTO `service_order` VALUES (36, 5, 1, 9, 5, 219.00, NULL, NULL, '2025-02-16 16:30:00', NULL, '2025-02-16 12:00:00', '2025-02-16 16:30:00', 0, NULL, NULL);
INSERT INTO `service_order` VALUES (37, 6, 2, 17, 5, 339.00, NULL, NULL, '2025-02-16 18:45:00', NULL, '2025-02-16 14:00:00', '2025-02-16 18:45:00', 0, NULL, NULL);
INSERT INTO `service_order` VALUES (38, 7, 3, 24, 5, 429.00, NULL, NULL, '2025-02-15 12:00:00', NULL, '2025-02-15 08:00:00', '2025-02-15 12:00:00', 0, NULL, NULL);
INSERT INTO `service_order` VALUES (39, 8, 4, 15, 5, 299.00, NULL, NULL, '2025-02-15 15:30:00', NULL, '2025-02-15 11:00:00', '2025-02-15 15:30:00', 0, NULL, NULL);
INSERT INTO `service_order` VALUES (40, 9, 1, 8, 5, 199.00, NULL, NULL, '2025-02-14 14:30:00', NULL, '2025-02-14 10:00:00', '2025-02-14 14:30:00', 0, NULL, NULL);
INSERT INTO `service_order` VALUES (41, 5, 2, 22, 5, 399.00, NULL, NULL, '2025-02-14 16:45:00', NULL, '2025-02-14 12:00:00', '2025-02-14 16:45:00', 0, NULL, NULL);
INSERT INTO `service_order` VALUES (42, 6, 3, 11, 5, 249.00, NULL, NULL, '2025-02-13 15:20:00', NULL, '2025-02-13 11:00:00', '2025-02-13 15:20:00', 0, NULL, NULL);
INSERT INTO `service_order` VALUES (43, 7, 4, 5, 5, 159.00, NULL, NULL, '2025-02-13 17:30:00', NULL, '2025-02-13 13:00:00', '2025-02-13 17:30:00', 0, NULL, NULL);
INSERT INTO `service_order` VALUES (44, 8, 1, 18, 5, 349.00, NULL, NULL, '2025-02-12 11:45:00', NULL, '2025-02-12 08:00:00', '2025-02-12 11:45:00', 0, NULL, NULL);
INSERT INTO `service_order` VALUES (45, 9, 2, 25, 5, 449.00, NULL, NULL, '2025-02-12 14:15:00', NULL, '2025-02-12 10:00:00', '2025-02-12 14:15:00', 0, NULL, NULL);
INSERT INTO `service_order` VALUES (46, 5, 3, 13, 5, 279.00, NULL, NULL, '2025-02-11 16:30:00', NULL, '2025-02-11 12:00:00', '2025-02-11 16:30:00', 0, NULL, NULL);
INSERT INTO `service_order` VALUES (47, 6, 4, 7, 5, 179.00, NULL, NULL, '2025-02-11 18:45:00', NULL, '2025-02-11 14:00:00', '2025-02-11 18:45:00', 0, NULL, NULL);
INSERT INTO `service_order` VALUES (48, 7, 1, 20, 5, 379.00, NULL, NULL, '2025-02-10 12:00:00', NULL, '2025-02-10 08:00:00', '2025-02-10 12:00:00', 0, NULL, NULL);
INSERT INTO `service_order` VALUES (49, 8, 2, 10, 5, 229.00, NULL, NULL, '2025-02-10 15:30:00', NULL, '2025-02-10 11:00:00', '2025-02-10 15:30:00', 0, NULL, NULL);
INSERT INTO `service_order` VALUES (50, 9, 3, 16, 5, 329.00, NULL, NULL, '2025-02-09 14:30:00', NULL, '2025-02-09 10:00:00', '2025-02-09 14:30:00', 0, NULL, NULL);
INSERT INTO `service_order` VALUES (51, 5, 4, 23, 5, 419.00, NULL, NULL, '2025-02-09 16:45:00', NULL, '2025-02-09 12:00:00', '2025-02-09 16:45:00', 0, NULL, NULL);
INSERT INTO `service_order` VALUES (52, 6, 1, 14, 5, 289.00, NULL, NULL, '2025-02-08 15:20:00', NULL, '2025-02-08 11:00:00', '2025-02-08 15:20:00', 0, NULL, NULL);
INSERT INTO `service_order` VALUES (53, 7, 2, 17, 5, 339.00, NULL, NULL, '2025-02-08 17:30:00', NULL, '2025-02-08 13:00:00', '2025-02-08 17:30:00', 0, NULL, NULL);
INSERT INTO `service_order` VALUES (54, 8, 3, 21, 5, 389.00, NULL, NULL, '2025-02-07 11:45:00', NULL, '2025-02-07 08:00:00', '2025-02-07 11:45:00', 0, NULL, NULL);
INSERT INTO `service_order` VALUES (55, 9, 4, 28, 5, 479.00, NULL, NULL, '2025-02-07 14:15:00', NULL, '2025-02-07 10:00:00', '2025-02-07 14:15:00', 0, NULL, NULL);
INSERT INTO `service_order` VALUES (56, 5, 1, 12, 5, 259.00, NULL, NULL, '2025-02-06 16:30:00', NULL, '2025-02-06 12:00:00', '2025-02-06 16:30:00', 0, NULL, NULL);
INSERT INTO `service_order` VALUES (57, 6, 2, 19, 5, 369.00, NULL, NULL, '2025-02-06 18:45:00', NULL, '2025-02-06 14:00:00', '2025-02-06 18:45:00', 0, NULL, NULL);
INSERT INTO `service_order` VALUES (58, 7, 3, 26, 5, 459.00, NULL, NULL, '2025-02-05 12:00:00', NULL, '2025-02-05 08:00:00', '2025-02-05 12:00:00', 0, NULL, NULL);
INSERT INTO `service_order` VALUES (59, 8, 4, 9, 5, 219.00, NULL, NULL, '2025-02-05 15:30:00', NULL, '2025-02-05 11:00:00', '2025-02-05 15:30:00', 0, NULL, NULL);
INSERT INTO `service_order` VALUES (60, 9, 1, 17, 5, 339.00, NULL, NULL, '2025-02-04 14:30:00', NULL, '2025-02-04 10:00:00', '2025-02-04 14:30:00', 0, NULL, NULL);
INSERT INTO `service_order` VALUES (61, 5, 2, 24, 5, 429.00, NULL, NULL, '2025-02-04 16:45:00', NULL, '2025-02-04 12:00:00', '2025-02-04 16:45:00', 0, NULL, NULL);
INSERT INTO `service_order` VALUES (62, 6, 3, 15, 5, 299.00, NULL, NULL, '2025-02-03 15:20:00', NULL, '2025-02-03 11:00:00', '2025-02-03 15:20:00', 0, NULL, NULL);
INSERT INTO `service_order` VALUES (63, 7, 4, 8, 5, 199.00, NULL, NULL, '2025-02-03 17:30:00', NULL, '2025-02-03 13:00:00', '2025-02-03 17:30:00', 0, NULL, NULL);
INSERT INTO `service_order` VALUES (64, 8, 1, 22, 5, 399.00, NULL, NULL, '2025-02-02 11:45:00', NULL, '2025-02-02 08:00:00', '2025-02-02 11:45:00', 0, NULL, NULL);
INSERT INTO `service_order` VALUES (65, 9, 2, 11, 5, 249.00, NULL, NULL, '2025-02-02 14:15:00', NULL, '2025-02-02 10:00:00', '2025-02-02 14:15:00', 0, NULL, NULL);
INSERT INTO `service_order` VALUES (66, 5, 3, 5, 5, 159.00, NULL, NULL, '2025-02-01 16:30:00', NULL, '2025-02-01 12:00:00', '2025-02-01 16:30:00', 0, NULL, NULL);
INSERT INTO `service_order` VALUES (67, 6, 4, 18, 5, 349.00, NULL, NULL, '2025-01-15 14:30:00', NULL, '2025-01-15 10:00:00', '2025-01-15 14:30:00', 0, NULL, NULL);
INSERT INTO `service_order` VALUES (68, 7, 1, 25, 5, 449.00, NULL, NULL, '2025-01-02 16:45:00', NULL, '2025-01-02 12:00:00', '2025-01-02 16:45:00', 0, NULL, NULL);
INSERT INTO `service_order` VALUES (69, 8, 2, 13, 5, 279.00, NULL, NULL, '2024-12-20 15:20:00', NULL, '2024-12-20 11:00:00', '2024-12-20 15:20:00', 0, NULL, NULL);
INSERT INTO `service_order` VALUES (70, 9, 3, 7, 5, 179.00, NULL, NULL, '2024-12-05 17:30:00', NULL, '2024-12-05 13:00:00', '2024-12-05 17:30:00', 0, NULL, NULL);
INSERT INTO `service_order` VALUES (71, 5, 4, 20, 5, 379.00, NULL, NULL, '2024-11-18 11:45:00', NULL, '2024-11-18 08:00:00', '2024-11-18 11:45:00', 0, NULL, NULL);
INSERT INTO `service_order` VALUES (72, 6, 1, 10, 5, 229.00, NULL, NULL, '2024-11-03 14:15:00', NULL, '2024-11-03 10:00:00', '2024-11-03 14:15:00', 0, NULL, NULL);
INSERT INTO `service_order` VALUES (73, 7, 2, 16, 5, 329.00, NULL, NULL, '2024-10-22 16:30:00', NULL, '2024-10-22 12:00:00', '2024-10-22 16:30:00', 0, NULL, NULL);
INSERT INTO `service_order` VALUES (74, 8, 3, 23, 5, 419.00, NULL, NULL, '2024-10-08 18:45:00', NULL, '2024-10-08 14:00:00', '2024-10-08 18:45:00', 0, NULL, NULL);
INSERT INTO `service_order` VALUES (75, 9, 4, 14, 5, 289.00, NULL, NULL, '2024-09-25 12:00:00', NULL, '2024-09-25 08:00:00', '2024-09-25 12:00:00', 0, NULL, NULL);
INSERT INTO `service_order` VALUES (76, 5, 1, 17, 5, 339.00, NULL, NULL, '2024-09-10 15:30:00', NULL, '2024-09-10 11:00:00', '2024-09-10 15:30:00', 0, NULL, NULL);
INSERT INTO `service_order` VALUES (77, 6, 2, 21, 5, 389.00, NULL, NULL, '2024-08-28 14:30:00', NULL, '2024-08-28 10:00:00', '2024-08-28 14:30:00', 0, NULL, NULL);
INSERT INTO `service_order` VALUES (78, 7, 3, 28, 5, 479.00, NULL, NULL, '2024-08-15 16:45:00', NULL, '2024-08-15 12:00:00', '2024-08-15 16:45:00', 0, NULL, NULL);
INSERT INTO `service_order` VALUES (79, 8, 4, 12, 5, 259.00, NULL, NULL, '2024-07-30 15:20:00', NULL, '2024-07-30 11:00:00', '2024-07-30 15:20:00', 0, NULL, NULL);
INSERT INTO `service_order` VALUES (80, 9, 1, 19, 5, 369.00, NULL, NULL, '2024-07-15 17:30:00', NULL, '2024-07-15 13:00:00', '2024-07-15 17:30:00', 0, NULL, NULL);
INSERT INTO `service_order` VALUES (81, 5, 2, 26, 5, 459.00, NULL, NULL, '2024-06-28 11:45:00', NULL, '2024-06-28 08:00:00', '2024-06-28 11:45:00', 0, NULL, NULL);
INSERT INTO `service_order` VALUES (82, 6, 3, 9, 5, 219.00, NULL, NULL, '2024-06-15 14:15:00', NULL, '2024-06-15 10:00:00', '2024-06-15 14:15:00', 0, NULL, NULL);
INSERT INTO `service_order` VALUES (83, 7, 4, 17, 5, 339.00, NULL, NULL, '2024-05-30 16:30:00', NULL, '2024-05-30 12:00:00', '2024-05-30 16:30:00', 0, NULL, NULL);
INSERT INTO `service_order` VALUES (84, 8, 1, 24, 5, 429.00, NULL, NULL, '2024-05-15 18:45:00', NULL, '2024-05-15 14:00:00', '2024-05-15 18:45:00', 0, NULL, NULL);
INSERT INTO `service_order` VALUES (85, 9, 2, 15, 5, 299.00, NULL, NULL, '2024-04-28 12:00:00', NULL, '2024-04-28 08:00:00', '2024-04-28 12:00:00', 0, NULL, NULL);
INSERT INTO `service_order` VALUES (86, 5, 3, 8, 5, 199.00, NULL, NULL, '2024-04-15 15:30:00', NULL, '2024-04-15 11:00:00', '2024-04-15 15:30:00', 0, NULL, NULL);
INSERT INTO `service_order` VALUES (87, 6, 4, 22, 5, 399.00, NULL, NULL, '2024-03-30 14:30:00', NULL, '2024-03-30 10:00:00', '2024-03-30 14:30:00', 0, NULL, NULL);
INSERT INTO `service_order` VALUES (88, 7, 1, 11, 5, 249.00, NULL, NULL, '2024-03-15 16:45:00', NULL, '2024-03-15 12:00:00', '2024-03-15 16:45:00', 0, NULL, NULL);
INSERT INTO `service_order` VALUES (89, 8, 2, 5, 5, 159.00, NULL, NULL, '2023-12-20 15:20:00', NULL, '2023-12-20 11:00:00', '2023-12-20 15:20:00', 0, NULL, NULL);
INSERT INTO `service_order` VALUES (90, 9, 3, 18, 5, 349.00, NULL, NULL, '2023-11-15 17:30:00', NULL, '2023-11-15 13:00:00', '2023-11-15 17:30:00', 0, NULL, NULL);
INSERT INTO `service_order` VALUES (91, 5, 4, 25, 5, 449.00, NULL, NULL, '2023-10-10 11:45:00', NULL, '2023-10-10 08:00:00', '2023-10-10 11:45:00', 0, NULL, NULL);
INSERT INTO `service_order` VALUES (92, 6, 1, 13, 5, 279.00, NULL, NULL, '2023-09-15 14:15:00', NULL, '2023-09-15 10:00:00', '2023-09-15 14:15:00', 0, NULL, NULL);
INSERT INTO `service_order` VALUES (93, 7, 2, 7, 5, 179.00, NULL, NULL, '2023-08-20 16:30:00', NULL, '2023-08-20 12:00:00', '2023-08-20 16:30:00', 0, NULL, NULL);
INSERT INTO `service_order` VALUES (94, 8, 3, 20, 5, 379.00, NULL, NULL, '2023-07-15 18:45:00', NULL, '2023-07-15 14:00:00', '2023-07-15 18:45:00', 0, NULL, NULL);
INSERT INTO `service_order` VALUES (95, 9, 4, 10, 5, 229.00, NULL, NULL, '2023-06-10 12:00:00', NULL, '2023-06-10 08:00:00', '2023-06-10 12:00:00', 0, NULL, NULL);
INSERT INTO `service_order` VALUES (96, 5, 1, 16, 5, 329.00, NULL, NULL, '2023-05-15 15:30:00', NULL, '2023-05-15 11:00:00', '2023-05-15 15:30:00', 0, NULL, NULL);
INSERT INTO `service_order` VALUES (97, 6, 2, 23, 5, 419.00, NULL, NULL, '2023-04-20 14:30:00', NULL, '2023-04-20 10:00:00', '2023-04-20 14:30:00', 0, NULL, NULL);
INSERT INTO `service_order` VALUES (98, 7, 3, 14, 5, 289.00, NULL, NULL, '2023-03-15 16:45:00', NULL, '2023-03-15 12:00:00', '2023-03-15 16:45:00', 0, NULL, NULL);
INSERT INTO `service_order` VALUES (99, 8, 4, 17, 5, 339.00, NULL, NULL, '2023-02-20 15:20:00', NULL, '2023-02-20 11:00:00', '2023-02-20 15:20:00', 0, NULL, NULL);
INSERT INTO `service_order` VALUES (100, 9, 1, 21, 5, 389.00, NULL, NULL, '2023-01-15 17:30:00', NULL, '2023-01-15 13:00:00', '2023-01-15 17:30:00', 0, NULL, NULL);
INSERT INTO `service_order` VALUES (101, 5, 2, 28, 5, 479.00, NULL, NULL, '2022-12-20 11:45:00', NULL, '2022-12-20 08:00:00', '2022-12-20 11:45:00', 0, NULL, NULL);
INSERT INTO `service_order` VALUES (102, 6, 3, 12, 5, 259.00, NULL, NULL, '2022-11-15 14:15:00', NULL, '2022-11-15 10:00:00', '2022-11-15 14:15:00', 0, NULL, NULL);
INSERT INTO `service_order` VALUES (103, 7, 4, 19, 5, 369.00, NULL, NULL, '2022-10-10 16:30:00', NULL, '2022-10-10 12:00:00', '2022-10-10 16:30:00', 0, NULL, NULL);
INSERT INTO `service_order` VALUES (104, 8, 1, 26, 5, 459.00, NULL, NULL, '2022-09-15 18:45:00', NULL, '2022-09-15 14:00:00', '2022-09-15 18:45:00', 0, NULL, NULL);
INSERT INTO `service_order` VALUES (105, 9, 2, 9, 5, 219.00, NULL, NULL, '2022-08-20 12:00:00', NULL, '2022-08-20 08:00:00', '2022-08-20 12:00:00', 0, NULL, NULL);
INSERT INTO `service_order` VALUES (106, 5, 3, 17, 5, 339.00, NULL, NULL, '2022-07-15 15:30:00', NULL, '2022-07-15 11:00:00', '2022-07-15 15:30:00', 0, NULL, NULL);
INSERT INTO `service_order` VALUES (107, 6, 4, 24, 5, 429.00, NULL, NULL, '2022-06-10 14:30:00', NULL, '2022-06-10 10:00:00', '2022-06-10 14:30:00', 0, NULL, NULL);
INSERT INTO `service_order` VALUES (108, 7, 1, 15, 5, 299.00, NULL, NULL, '2022-05-15 16:45:00', NULL, '2022-05-15 12:00:00', '2022-05-15 16:45:00', 0, NULL, NULL);
INSERT INTO `service_order` VALUES (109, 8, 2, 8, 5, 199.00, NULL, NULL, '2022-04-20 15:20:00', NULL, '2022-04-20 11:00:00', '2022-04-20 15:20:00', 0, NULL, NULL);
INSERT INTO `service_order` VALUES (110, 9, 3, 22, 5, 399.00, NULL, NULL, '2022-03-15 17:30:00', NULL, '2022-03-15 13:00:00', '2022-03-15 17:30:00', 0, NULL, NULL);
INSERT INTO `service_order` VALUES (111, 5, 4, 11, 5, 249.00, NULL, NULL, '2022-02-20 11:45:00', NULL, '2022-02-20 08:00:00', '2022-02-20 11:45:00', 0, NULL, NULL);
INSERT INTO `service_order` VALUES (112, 6, 1, 5, 5, 159.00, NULL, NULL, '2022-01-15 14:15:00', NULL, '2022-01-15 10:00:00', '2022-01-15 14:15:00', 0, NULL, NULL);
INSERT INTO `service_order` VALUES (113, 5, 2, 3, 1, 300.00, NULL, NULL, NULL, '{\"服务时间\":\"2025-04-30 00:00\",\"服务时长\":2,\"联系电话\":\"15252393509\",\"服务地址\":\"江苏省淮安市\",\"备注说明\":\"\",\"订单金额\":\"300.00\"}', NULL, NULL, 0, NULL, NULL);
INSERT INTO `service_order` VALUES (114, 5, 2, 5, 1, 1000.00, NULL, NULL, NULL, '{\"服务时间\":\"2025-05-21 00:00\",\"服务时长\":2,\"联系电话\":\"15252393509\",\"服务地址\":\"江苏省淮安市\",\"备注说明\":\"\",\"订单金额\":\"1000.00\"}', '2025-05-09 23:38:57', '2025-05-09 23:38:57', 0, NULL, NULL);
INSERT INTO `service_order` VALUES (115, 5, 2, 9, 2, 14000.00, NULL, NULL, NULL, '{\"服务时间\":\"2025-05-21 00:00\",\"服务时长\":2,\"联系电话\":\"15252393509\",\"服务地址\":\"江苏省淮安市\",\"备注说明\":\"\",\"订单金额\":\"14000.00\"}', '2025-05-09 23:39:56', '2025-06-01 14:27:57', 0, NULL, NULL);
INSERT INTO `service_order` VALUES (116, 5, 2, 1, 1, 400.00, NULL, NULL, NULL, '{\"服务时间\":\"2025-07-10 00:00\",\"服务时长\":2,\"联系电话\":\"15252393509\",\"服务地址\":\"江苏省淮安市\",\"备注说明\":\"\",\"订单金额\":\"400.00\"}', '2025-07-10 15:43:07', '2025-07-10 15:43:07', 0, NULL, NULL);
INSERT INTO `service_order` VALUES (117, 5, 2, 1, 1, 400.00, NULL, NULL, NULL, '{\"联系电话\":\"15252393509\",\"服务地址\":\"江苏省淮安市\",\"备注说明\":\"\"}', '2025-07-10 17:35:38', '2025-07-10 17:35:38', 0, '2025-07-10 16:00:00', 2);
INSERT INTO `service_order` VALUES (118, 5, 2, 1, 6, 400.00, '不需要了', '2025-07-10 17:36:41', NULL, '{\"联系电话\":\"15252393509\",\"服务地址\":\"江苏省淮安市\",\"备注说明\":\"OK\"}', '2025-07-10 17:36:08', '2025-07-10 17:52:24', 0, '2025-07-11 00:00:00', 2);
INSERT INTO `service_order` VALUES (119, 5, 2, 1, 1, 400.00, NULL, NULL, NULL, '{\"联系电话\":\"15252393509\",\"服务地址\":\"江苏省淮安市\",\"备注说明\":\"\"}', '2025-07-10 17:48:35', '2025-07-10 17:48:35', 0, '2025-07-11 00:00:00', 2);
INSERT INTO `service_order` VALUES (120, 5, 2, 1, 5, 200.00, NULL, NULL, '2025-07-10 17:50:24', '{\"联系电话\":\"15252393509\",\"服务地址\":\"江苏省淮安市\",\"备注说明\":\"OK\"}', '2025-07-10 17:49:11', '2025-07-10 17:52:58', 0, '2025-07-10 15:00:00', 1);

-- ----------------------------
-- Table structure for service_review
-- ----------------------------
DROP TABLE IF EXISTS `service_review`;
CREATE TABLE `service_review`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '评价ID',
  `order_id` bigint NOT NULL COMMENT '订单ID',
  `user_id` bigint NOT NULL COMMENT '用户ID',
  `staff_id` bigint NOT NULL COMMENT '服务人员ID',
  `skill_rating` int NOT NULL COMMENT '技能满意度评分(1-5)',
  `attitude_rating` int NOT NULL COMMENT '服务态度评分(1-5)',
  `experience_rating` int NOT NULL COMMENT '综合体验评分(1-5)',
  `overall_rating` decimal(2, 1) NOT NULL COMMENT '总体评分',
  `content` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL COMMENT '评价内容',
  `create_time` datetime NULL DEFAULT CURRENT_TIMESTAMP,
  `update_time` datetime NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `uk_order_id`(`order_id` ASC) USING BTREE,
  INDEX `idx_staff_id`(`staff_id` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 11 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '服务评价表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of service_review
-- ----------------------------
INSERT INTO `service_review` VALUES (1, 1, 6, 2, 5, 5, 4, 4.7, '服务很专业，态度很好，下次还会预约', '2025-02-17 14:25:51', '2025-02-21 18:56:00');
INSERT INTO `service_review` VALUES (2, 2, 6, 2, 5, 4, 5, 4.7, '打扫得很干净，很满意', '2025-02-19 14:25:51', '2025-02-21 18:56:02');
INSERT INTO `service_review` VALUES (4, 6, 8, 4, 5, 4, 4, 4.3, '玻璃擦得很干净，速度也快', '2025-02-14 14:25:51', '2025-02-21 18:56:04');
INSERT INTO `service_review` VALUES (5, 7, 9, 2, 4, 5, 4, 4.3, '服务态度很好，准时准点', '2025-02-16 14:25:51', '2025-02-21 18:56:07');
INSERT INTO `service_review` VALUES (7, 10, 5, 1, 5, 5, 4, 4.7, '好！', NULL, NULL);

-- ----------------------------
-- Table structure for service_staff
-- ----------------------------
DROP TABLE IF EXISTS `service_staff`;
CREATE TABLE `service_staff`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '服务人员ID',
  `user_id` bigint NOT NULL COMMENT '关联用户ID',
  `service_type` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '服务类型(JSON格式)',
  `experience` int NULL DEFAULT 0 COMMENT '工作经验年限',
  `rating` decimal(2, 1) NULL DEFAULT 5.0 COMMENT '综合评分',
  `price_per_hour` decimal(10, 2) NULL DEFAULT NULL COMMENT '时薪',
  `description` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL COMMENT '个人描述',
  `certificates` json NULL COMMENT '证书信息(JSON格式)',
  `work_area` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '服务区域',
  `total_orders` int NULL DEFAULT 0 COMMENT '总订单数',
  `completion_rate` decimal(5, 2) NULL DEFAULT 100.00 COMMENT '完成率',
  `create_time` datetime NULL DEFAULT CURRENT_TIMESTAMP,
  `update_time` datetime NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `is_deleted` tinyint NULL DEFAULT 0 COMMENT '是否删除(0:未删除,1:已删除)',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `uk_user_id`(`user_id` ASC) USING BTREE,
  INDEX `idx_rating`(`rating` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 15 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '服务人员表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of service_staff
-- ----------------------------
INSERT INTO `service_staff` VALUES (1, 10, '[\"保洁\",\"护工\"]', 5, 4.7, 50.00, '专业保洁护工，五年经验', '{\"健康证\": \"2023001\", \"职业资格证\": \"2023002\"}', '朝阳区,海淀区', 27, 96.40, '2025-02-21 14:24:29', '2025-07-10 17:51:02', 0);
INSERT INTO `service_staff` VALUES (2, 11, '[\"保洁服务\",\"护理服务\",\"母婴服务\"]', 8, 4.4, 80.00, '专业月嫂，八年经验', '[{\"code\": \"11\", \"name\": \"1\", \"issueDate\": \"2025-02-21\"}]', '西城区,东城区', 25, 71.40, '2025-02-21 14:24:29', '2025-07-10 17:51:02', 0);
INSERT INTO `service_staff` VALUES (3, 12, '[\"保姆\",\"护工\"]', 6, 4.8, 60.00, '专业保姆，六年经验', '{\"健康证\": \"2023005\", \"育婴师证\": \"2023006\"}', '朝阳区,东城区', 22, 95.70, '2025-02-21 14:24:29', '2025-07-10 17:51:02', 0);
INSERT INTO `service_staff` VALUES (4, 13, '[\"保洁\",\"保姆\"]', 4, 4.6, 45.00, '专业保洁保姆，四年经验', '{\"健康证\": \"2023007\", \"职业资格证\": \"2023008\"}', '海淀区,丰台区', 22, 95.70, '2025-02-21 14:24:29', '2025-07-10 17:51:02', 0);
INSERT INTO `service_staff` VALUES (14, 16, '[\"课业辅导\"]', 2, 5.0, 30.00, '', '[]', '111', 0, 100.00, NULL, NULL, 1);

-- ----------------------------
-- Table structure for staff_service_item
-- ----------------------------
DROP TABLE IF EXISTS `staff_service_item`;
CREATE TABLE `staff_service_item`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '关联ID',
  `staff_id` bigint NOT NULL COMMENT '服务人员ID',
  `service_id` bigint NOT NULL COMMENT '服务项目ID',
  `status` tinyint NULL DEFAULT 1 COMMENT '状态(0:禁用,1:正常)',
  `create_time` datetime NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` datetime NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `uk_staff_service`(`staff_id` ASC, `service_id` ASC) USING BTREE,
  INDEX `idx_staff_id`(`staff_id` ASC) USING BTREE,
  INDEX `idx_service_id`(`service_id` ASC) USING BTREE,
  CONSTRAINT `fk_ssi_service_id` FOREIGN KEY (`service_id`) REFERENCES `service_item` (`id`) ON DELETE CASCADE ON UPDATE RESTRICT,
  CONSTRAINT `fk_ssi_staff_id` FOREIGN KEY (`staff_id`) REFERENCES `service_staff` (`id`) ON DELETE CASCADE ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 9 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '员工服务项目关联表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of staff_service_item
-- ----------------------------
INSERT INTO `staff_service_item` VALUES (4, 2, 1, 1, NULL, NULL);
INSERT INTO `staff_service_item` VALUES (5, 2, 2, 1, NULL, NULL);
INSERT INTO `staff_service_item` VALUES (6, 2, 3, 1, NULL, NULL);
INSERT INTO `staff_service_item` VALUES (7, 2, 5, 1, NULL, NULL);
INSERT INTO `staff_service_item` VALUES (8, 2, 9, 1, NULL, NULL);

-- ----------------------------
-- Table structure for sys_menu
-- ----------------------------
DROP TABLE IF EXISTS `sys_menu`;
CREATE TABLE `sys_menu`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '菜单名称',
  `path` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '菜单路径',
  `component` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '组件路径',
  `icon` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '菜单图标',
  `description` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '描述',
  `pid` int NULL DEFAULT NULL COMMENT '父菜单ID',
  `sort_num` int NULL DEFAULT 1 COMMENT '排序号',
  `hidden` tinyint NULL DEFAULT 0 COMMENT '是否隐藏',
  `created_time` datetime NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_time` datetime NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `idx_pid`(`pid` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 18 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '系统菜单表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of sys_menu
-- ----------------------------
INSERT INTO `sys_menu` VALUES (1, '工作台', '/dashboard', 'Dashboard', 'House', '后台管理首页', NULL, 1, 0, '2025-02-21 09:59:35', '2025-02-21 10:03:44');
INSERT INTO `sys_menu` VALUES (2, '人员管理', '/user', '', 'User', '用户相关管理', NULL, 2, 0, '2025-02-21 09:59:35', '2025-02-21 09:59:35');
INSERT INTO `sys_menu` VALUES (3, '服务中心', '/service', '', 'Service', '服务相关管理', NULL, 3, 0, '2025-02-21 09:59:35', '2025-02-21 09:59:35');
INSERT INTO `sys_menu` VALUES (4, '订单中心', '/order', '', 'Tickets', '订单相关管理', NULL, 4, 0, '2025-02-21 09:59:35', '2025-02-21 09:59:35');
INSERT INTO `sys_menu` VALUES (5, '系统配置', '/system', '', 'Setting', '系统设置管理', NULL, 5, 0, '2025-02-21 09:59:35', '2025-02-21 09:59:35');
INSERT INTO `sys_menu` VALUES (6, '客户列表', '/user/list', 'user/List', 'Avatar', '用户信息管理', 2, 1, 0, '2025-02-21 09:59:35', '2025-02-21 09:59:35');
INSERT INTO `sys_menu` VALUES (7, '家政人员', '/user/staff', 'user/Staff', 'UserFilled', '服务人员管理', 2, 2, 0, '2025-02-21 09:59:35', '2025-02-21 09:59:35');
INSERT INTO `sys_menu` VALUES (8, '服务管理', '/service/list', 'service/List', 'Grid', '服务项目列表', 3, 1, 0, '2025-02-21 09:59:35', '2025-02-21 09:59:35');
INSERT INTO `sys_menu` VALUES (9, '分类管理', '/service/category', 'service/Category', 'Files', '服务分类管理', 3, 2, 0, '2025-02-21 09:59:35', '2025-02-21 09:59:35');
INSERT INTO `sys_menu` VALUES (10, '收藏管理', '/service/favorite', 'service/FavoriteList', 'Collection', '服务类型管理', 3, 3, 0, '2025-02-21 09:59:35', '2025-02-21 18:57:24');
INSERT INTO `sys_menu` VALUES (11, '订单列表', '/order/list', 'order/List', 'Document', '订单列表管理', 4, 1, 0, '2025-02-21 09:59:35', '2025-02-21 09:59:35');
INSERT INTO `sys_menu` VALUES (12, '服务评价', '/order/reviews', 'order/Reviews', 'ChatLineRound', '订单评价列表', 4, 2, 0, '2025-02-21 09:59:35', '2025-02-21 09:59:35');
INSERT INTO `sys_menu` VALUES (13, '角色权限', '/system/role', 'system/RoleList', 'UserFilled', '角色权限管理', 5, 1, 0, '2025-02-21 09:59:35', '2025-02-21 11:03:39');
INSERT INTO `sys_menu` VALUES (14, '菜单配置', '/system/menu', 'system/MenuList', 'Menu', '系统菜单配置', 5, 2, 0, '2025-02-21 09:59:35', '2025-02-21 11:03:34');
INSERT INTO `sys_menu` VALUES (15, '个人信息', '/user/person', '/user/PersonInfo', 'Avatar', '', 2, 1, 0, '2025-02-21 19:51:33', '2025-02-21 19:51:56');
INSERT INTO `sys_menu` VALUES (16, '轮播图管理', '/system/banner', 'system/BannerList', 'Camera', '', 5, 1, 0, '2025-02-21 21:44:31', '2025-02-21 21:44:57');
INSERT INTO `sys_menu` VALUES (17, '聊天消息', '/chat/list', 'chat/List', 'ChatDotRound', '', 5, 1, 0, '2025-03-20 23:21:29', '2025-03-20 23:32:07');

-- ----------------------------
-- Table structure for sys_role
-- ----------------------------
DROP TABLE IF EXISTS `sys_role`;
CREATE TABLE `sys_role`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `code` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '角色编码',
  `name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '角色名称',
  `description` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '描述',
  `is_deleted` tinyint NULL DEFAULT 0 COMMENT '是否删除(0:未删除,1:已删除)',
  `created_time` datetime NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_time` datetime NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `uk_code`(`code` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 4 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '系统角色表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of sys_role
-- ----------------------------
INSERT INTO `sys_role` VALUES (1, 'ADMIN', '系统管理员', '超级管理员角色', 0, '2025-02-21 10:03:11', '2025-03-20 23:22:11');
INSERT INTO `sys_role` VALUES (2, 'USER', '普通用户', '普通注册用户角色', 0, '2025-02-21 10:03:15', '2025-02-21 10:03:18');
INSERT INTO `sys_role` VALUES (3, 'STAFF', '家政人员', '', 0, '2025-02-21 15:03:33', '2025-02-21 20:34:22');

-- ----------------------------
-- Table structure for sys_role_menu
-- ----------------------------
DROP TABLE IF EXISTS `sys_role_menu`;
CREATE TABLE `sys_role_menu`  (
  `role_id` int NOT NULL,
  `menu_id` int NOT NULL,
  `created_time` datetime NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`role_id`, `menu_id`) USING BTREE,
  INDEX `idx_menu_id`(`menu_id` ASC) USING BTREE,
  CONSTRAINT `fk_rm_menu_id` FOREIGN KEY (`menu_id`) REFERENCES `sys_menu` (`id`) ON DELETE CASCADE ON UPDATE RESTRICT,
  CONSTRAINT `fk_rm_role_id` FOREIGN KEY (`role_id`) REFERENCES `sys_role` (`id`) ON DELETE CASCADE ON UPDATE RESTRICT
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '角色菜单关联表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of sys_role_menu
-- ----------------------------
INSERT INTO `sys_role_menu` VALUES (1, 1, '2025-03-20 23:22:11');
INSERT INTO `sys_role_menu` VALUES (1, 2, '2025-03-20 23:22:11');
INSERT INTO `sys_role_menu` VALUES (1, 3, '2025-03-20 23:22:11');
INSERT INTO `sys_role_menu` VALUES (1, 4, '2025-03-20 23:22:11');
INSERT INTO `sys_role_menu` VALUES (1, 5, '2025-03-20 23:22:11');
INSERT INTO `sys_role_menu` VALUES (1, 6, '2025-03-20 23:22:11');
INSERT INTO `sys_role_menu` VALUES (1, 7, '2025-03-20 23:22:11');
INSERT INTO `sys_role_menu` VALUES (1, 8, '2025-03-20 23:22:11');
INSERT INTO `sys_role_menu` VALUES (1, 9, '2025-03-20 23:22:11');
INSERT INTO `sys_role_menu` VALUES (1, 10, '2025-03-20 23:22:11');
INSERT INTO `sys_role_menu` VALUES (1, 11, '2025-03-20 23:22:11');
INSERT INTO `sys_role_menu` VALUES (1, 12, '2025-03-20 23:22:11');
INSERT INTO `sys_role_menu` VALUES (1, 13, '2025-03-20 23:22:11');
INSERT INTO `sys_role_menu` VALUES (1, 14, '2025-03-20 23:22:11');
INSERT INTO `sys_role_menu` VALUES (1, 15, '2025-03-20 23:22:11');
INSERT INTO `sys_role_menu` VALUES (1, 16, '2025-03-20 23:22:11');
INSERT INTO `sys_role_menu` VALUES (1, 17, '2025-03-20 23:22:11');
INSERT INTO `sys_role_menu` VALUES (3, 1, '2025-02-21 20:34:22');
INSERT INTO `sys_role_menu` VALUES (3, 2, '2025-02-21 20:34:22');
INSERT INTO `sys_role_menu` VALUES (3, 4, '2025-02-21 20:34:22');
INSERT INTO `sys_role_menu` VALUES (3, 11, '2025-02-21 20:34:22');
INSERT INTO `sys_role_menu` VALUES (3, 15, '2025-02-21 20:34:22');

-- ----------------------------
-- Table structure for user
-- ----------------------------
DROP TABLE IF EXISTS `user`;
CREATE TABLE `user`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '用户ID',
  `username` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '用户名',
  `password` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '密码(加密存储)',
  `email` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '邮箱',
  `phone` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '手机号',
  `role_code` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '角色code(USER/STAFF/ADMIN)',
  `name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '姓名',
  `id_card` varchar(18) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '身份证号',
  `address` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '地址',
  `avatar` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '头像URL',
  `gender` tinyint NULL DEFAULT NULL COMMENT '性别(0:女,1:男)',
  `age` int NULL DEFAULT NULL COMMENT '年龄',
  `status` tinyint NULL DEFAULT 1 COMMENT '状态(0:禁用,1:正常)',
  `create_time` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `update_time` datetime NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `uk_username`(`username` ASC) USING BTREE,
  INDEX `idx_role_code`(`role_code` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 19 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '用户信息表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of user
-- ----------------------------
INSERT INTO `user` VALUES (1, 'admin', '$2a$10$xzzdI9wl.Pk9T96tnX.x1Od6.hPFJsATbajlsjZHki3QdYEB00dmy', '1796145608@qq.com', '15252393509', 'ADMIN', '小张', '320821200104093915', '无', '/img/1740118118080.jpeg', 1, 22, 1, '2025-02-21 10:05:44', '2025-02-21 18:59:19');
INSERT INTO `user` VALUES (5, 'test', '$2a$10$xzzdI9wl.Pk9T96tnX.x1Od6.hPFJsATbajlsjZHki3QdYEB00dmy', '1796145608@qq.com', '15252393509', 'USER', '蒋响', '320821200104093915', '江苏省淮安市', '/img/1740197274138.jpeg', 1, 25, 1, NULL, '2025-02-21 22:44:01');
INSERT INTO `user` VALUES (6, 'user001', 'e10adc3949ba59abbe56e057f20f883e', 'zhang@example.com', '13800138001', 'USER', '张三', '110101199001011234', '北京市朝阳区建国路1号', '', 0, 32, 1, '2025-02-21 14:24:29', '2025-02-21 19:07:14');
INSERT INTO `user` VALUES (7, 'user002', 'e10adc3949ba59abbe56e057f20f883e', 'li@example.com', '13800138002', 'USER', '李四', '110101199002022345', '北京市海淀区中关村5号', '', 1, 28, 1, '2025-02-21 14:24:29', '2025-02-21 19:07:18');
INSERT INTO `user` VALUES (8, 'user003', 'e10adc3949ba59abbe56e057f20f883e', 'chen@example.com', '13800138006', 'USER', '陈七', '110101199103033456', '北京市朝阳区三里屯1号', '', 1, 25, 1, '2025-02-21 14:24:29', '2025-02-21 19:07:22');
INSERT INTO `user` VALUES (9, 'user004', 'e10adc3949ba59abbe56e057f20f883e', 'liu@example.com', '13800138007', 'USER', '刘八', '110101199204044567', '北京市海淀区五道口2号', NULL, 1, 30, 1, '2025-02-21 14:24:29', '2025-02-21 19:07:25');
INSERT INTO `user` VALUES (10, 'staff', '$2a$10$xzzdI9wl.Pk9T96tnX.x1Od6.hPFJsATbajlsjZHki3QdYEB00dmy', 'wang@example.com', '13800138003', 'STAFF', '王五', '110101198503033456', '北京市西城区西直门2号', '/img/1740145121304.png', 0, 38, 1, '2025-02-21 14:24:29', '2025-02-21 20:00:08');
INSERT INTO `user` VALUES (11, 'staff002', '$2a$10$xzzdI9wl.Pk9T96tnX.x1Od6.hPFJsATbajlsjZHki3QdYEB00dmy', 'zhao@example.com', '13800138004', 'STAFF', '赵六', '110101198704044567', '北京市东城区东直门3号', '', 0, 35, 1, '2025-02-21 14:24:29', '2025-03-18 19:13:46');
INSERT INTO `user` VALUES (12, 'staff003', '$2a$10$xzzdI9wl.Pk9T96tnX.x1Od6.hPFJsATbajlsjZHki3QdYEB00dmy', 'sun@example.com', '13800138008', 'STAFF', '孙九', '110101198805055678', '北京市朝阳区望京1号', '', 0, 35, 1, '2025-02-21 14:24:29', '2025-05-28 23:50:05');
INSERT INTO `user` VALUES (13, 'staff004', '$2a$10$xzzdI9wl.Pk9T96tnX.x1Od6.hPFJsATbajlsjZHki3QdYEB00dmy', 'zhou@example.com', '13800138009', 'STAFF', '周十', '110101198906066789', '北京市海淀区上地3号', '', 1, 34, 1, '2025-02-21 14:24:29', '2025-05-28 16:36:29');
INSERT INTO `user` VALUES (14, 'admin001', 'e10adc3949ba59abbe56e057f20f883e', 'admin@example.com', '13800138005', 'ADMIN', '管理员', '110101199505055678', '北京市丰台区丰台路1号', NULL, 1, 28, 1, '2025-02-21 14:24:29', '2025-02-21 19:07:31');
INSERT INTO `user` VALUES (15, 'staff666', '$2a$10$R.KoA.VOQj3r0jZxlinVhu85rwUz4wnxiyz6qEUn3Kx77yY5TPaCq', '1796145604@qq.com', '15252393500', 'STAFF', '蒋响', '320821200104093915', '无', '', 1, 33, 1, NULL, NULL);
INSERT INTO `user` VALUES (16, '111111111', '$2a$10$CPjsnh1hNlnNLkz77jYioe21.2AS0gKWfVDhrtnE5m6UaSo5Z2DwO', '111111111@qq.com', '', 'STAFF', '111', '', '', '', 1, 4, 1, NULL, NULL);
INSERT INTO `user` VALUES (17, '1111111111s', '$2a$10$5ZyM45GVmR7IE9KBzPHbSeYYmJBKXI4eJNpXF2zNu43L12wI2q/1O', '1796145608@qq.com', '', 'ADMIN', '蒋响', '', '无', '', 1, 0, 1, NULL, NULL);
INSERT INTO `user` VALUES (18, 'ftfxadmin', '$2a$10$xgIHvoUEyHAPcczhQOcwPukQV/ZouqtpagxHgrugfziz65D//S6..', '141115615@163.com', '15126515611', 'ADMIN', 'jiang', '320820200504093916', '无', '', 1, 15, 1, '2025-05-09 16:15:56', NULL);

-- ----------------------------
-- Table structure for user_favorite
-- ----------------------------
DROP TABLE IF EXISTS `user_favorite`;
CREATE TABLE `user_favorite`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '收藏ID',
  `user_id` bigint NOT NULL COMMENT '用户ID',
  `service_id` bigint NOT NULL COMMENT '服务ID',
  `create_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `uk_user_service`(`user_id` ASC, `service_id` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 30 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '用户收藏表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of user_favorite
-- ----------------------------
INSERT INTO `user_favorite` VALUES (2, 6, 8, '2024-01-16 14:20:00');
INSERT INTO `user_favorite` VALUES (3, 6, 15, '2024-01-17 09:45:00');
INSERT INTO `user_favorite` VALUES (4, 7, 2, '2024-01-18 16:30:00');
INSERT INTO `user_favorite` VALUES (5, 7, 11, '2024-01-19 11:25:00');
INSERT INTO `user_favorite` VALUES (6, 7, 21, '2024-01-20 13:40:00');
INSERT INTO `user_favorite` VALUES (7, 7, 28, '2024-01-21 15:15:00');
INSERT INTO `user_favorite` VALUES (8, 8, 5, '2024-02-01 09:00:00');
INSERT INTO `user_favorite` VALUES (9, 8, 13, '2024-02-02 10:30:00');
INSERT INTO `user_favorite` VALUES (10, 8, 19, '2024-02-03 14:20:00');
INSERT INTO `user_favorite` VALUES (11, 8, 25, '2024-02-04 16:45:00');
INSERT INTO `user_favorite` VALUES (12, 9, 1, '2024-02-05 11:30:00');
INSERT INTO `user_favorite` VALUES (13, 9, 7, '2024-02-06 13:15:00');
INSERT INTO `user_favorite` VALUES (14, 9, 16, '2024-02-07 15:40:00');
INSERT INTO `user_favorite` VALUES (15, 9, 23, '2024-02-08 17:20:00');
INSERT INTO `user_favorite` VALUES (26, 5, 13, '2025-02-22 15:55:24');

SET FOREIGN_KEY_CHECKS = 1;
