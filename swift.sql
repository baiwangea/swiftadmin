/*
 Navicat Premium Dump SQL

 Source Server         : Dnmp-local-5
 Source Server Type    : MySQL
 Source Server Version : 50741 (5.7.41-log)
 Source Host           : localhost:3306
 Source Schema         : swift

 Target Server Type    : MySQL
 Target Server Version : 50741 (5.7.41-log)
 File Encoding         : 65001

 Date: 04/09/2025 00:34:54
*/

SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

-- ----------------------------
-- Table structure for sa_admin
-- ----------------------------
DROP TABLE IF EXISTS `sa_admin`;
CREATE TABLE `sa_admin` (
  `id` mediumint(11) unsigned NOT NULL AUTO_INCREMENT COMMENT '主键',
  `group_id` varchar(255) NOT NULL COMMENT '分组id',
  `department_id` varchar(255) DEFAULT NULL COMMENT '部门id',
  `jobs_id` varchar(255) DEFAULT NULL COMMENT '岗位id',
  `name` varchar(255) NOT NULL COMMENT '帐号',
  `nickname` varchar(255) DEFAULT NULL COMMENT '用户昵称',
  `pwd` varchar(64) NOT NULL COMMENT '密码',
  `sex` tinyint(1) NOT NULL DEFAULT '1' COMMENT '性别',
  `tags` varchar(255) DEFAULT NULL COMMENT '用户标签',
  `face` varchar(255) DEFAULT '/static/images/user_default.jpg' COMMENT '头像',
  `mood` varchar(255) DEFAULT NULL COMMENT '每日心情',
  `email` varchar(32) NOT NULL COMMENT '邮箱',
  `area` char(5) DEFAULT NULL COMMENT '区号',
  `mobile` varchar(16) DEFAULT NULL COMMENT '手机',
  `content` text COMMENT '简介',
  `count` smallint(6) DEFAULT NULL COMMENT '登录次数',
  `address` varchar(255) DEFAULT NULL COMMENT '用户地址',
  `login_ip` varchar(32) DEFAULT NULL COMMENT '登录IP',
  `login_time` int(11) DEFAULT NULL COMMENT '最后登录时间',
  `create_ip` varchar(32) DEFAULT NULL COMMENT '注册IP',
  `status` int(1) unsigned NOT NULL DEFAULT '1' COMMENT '用户状态',
  `banned` varchar(255) DEFAULT NULL COMMENT '封号原因',
  `create_time` int(11) DEFAULT NULL COMMENT '注册时间',
  `update_time` int(11) NOT NULL COMMENT '修改时间',
  `delete_time` int(11) DEFAULT NULL COMMENT '软删除标识',
  PRIMARY KEY (`id`) USING BTREE,
  KEY `id` (`id`) USING BTREE,
  KEY `name` (`name`) USING BTREE,
  KEY `pwd` (`pwd`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 ROW_FORMAT=DYNAMIC COMMENT='后台管理员表';

-- ----------------------------
-- Records of sa_admin
-- ----------------------------
BEGIN;
INSERT INTO `sa_admin` (`id`, `group_id`, `department_id`, `jobs_id`, `name`, `nickname`, `pwd`, `sex`, `tags`, `face`, `mood`, `email`, `area`, `mobile`, `content`, `count`, `address`, `login_ip`, `login_time`, `create_ip`, `status`, `banned`, `create_time`, `update_time`, `delete_time`) VALUES (1, '1,2', '2', '3', 'admin', '超级管理员', '13682bec405cf4b9002e6e8306312ce6', 1, 'a:3:{i:0;s:12:\"测试效果\";i:1;s:15:\"隔壁帅小伙\";i:2;s:9:\"技术宅\";}', '/upload/avatars/f8e34ec67a2a0233_100x100.jpg', '海阔天空，有容乃大', 'admin@swiftadmin.net', '0310', '15188888888', '高级管理人员', 419, '河北省邯郸市', '127.0.0.1', 1744295582, '3232254977', 1, NULL, 1596682835, 1744295582, NULL);
INSERT INTO `sa_admin` (`id`, `group_id`, `department_id`, `jobs_id`, `name`, `nickname`, `pwd`, `sex`, `tags`, `face`, `mood`, `email`, `area`, `mobile`, `content`, `count`, `address`, `login_ip`, `login_time`, `create_ip`, `status`, `banned`, `create_time`, `update_time`, `delete_time`) VALUES (2, '2', '4', '5,4', 'ceshi', '测试用户', '13682bec405cf4b9002e6e8306312ce6', 1, 'a:3:{i:0;s:6:\"呵呵\";i:1;s:5:\"Think\";i:2;s:12:\"铁血柔肠\";}', '/upload/avatars/a0b923820dcc509a_100x100.png', 'PHP是全世界最好的语言', 'baimei@your.com', '0310', '15188888888', '我原本以为吕布已经天下无敌了，没想到还有比吕布勇猛的，这谁的部将？', 58, '河北省邯郸市廉颇大道110号指挥中心', '127.0.0.1', 1687154742, '3232254977', 1, '违规', 1609836672, 1687154742, NULL);
COMMIT;

-- ----------------------------
-- Table structure for sa_admin_access
-- ----------------------------
DROP TABLE IF EXISTS `sa_admin_access`;
CREATE TABLE `sa_admin_access` (
  `admin_id` mediumint(8) unsigned NOT NULL COMMENT '用户ID',
  `group_id` varchar(255) DEFAULT NULL COMMENT '管理员分组',
  `rules` varchar(2048) DEFAULT NULL COMMENT '自定义权限',
  `cates` varchar(2048) DEFAULT NULL COMMENT '栏目权限',
  KEY `uid` (`admin_id`) USING BTREE,
  KEY `group_id` (`group_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 ROW_FORMAT=DYNAMIC COMMENT='组规则表';

-- ----------------------------
-- Records of sa_admin_access
-- ----------------------------
BEGIN;
INSERT INTO `sa_admin_access` (`admin_id`, `group_id`, `rules`, `cates`) VALUES (1, '1,2', '5,11,12,13,15,16,17,18,19,20,21,22,23,24,25,26,115,116', NULL);
INSERT INTO `sa_admin_access` (`admin_id`, `group_id`, `rules`, `cates`) VALUES (2, '2', '85,86,90,91,92,93,100,101,103,107,108,109,110,111,112', '');
COMMIT;

-- ----------------------------
-- Table structure for sa_admin_group
-- ----------------------------
DROP TABLE IF EXISTS `sa_admin_group`;
CREATE TABLE `sa_admin_group` (
  `id` mediumint(8) unsigned NOT NULL AUTO_INCREMENT COMMENT '主键',
  `pid` int(11) NOT NULL COMMENT '父组id',
  `jobid` int(11) DEFAULT NULL COMMENT '体系id',
  `title` char(100) CHARACTER SET utf8 NOT NULL DEFAULT '' COMMENT '分组名称',
  `alias` varchar(255) DEFAULT NULL COMMENT '标识',
  `type` int(11) DEFAULT NULL COMMENT '分组类型',
  `status` tinyint(1) DEFAULT '1' COMMENT '状态',
  `content` varchar(255) DEFAULT NULL COMMENT '备注',
  `rules` varchar(2048) CHARACTER SET utf8 DEFAULT '' COMMENT '规则字符串',
  `cates` varchar(2048) DEFAULT '' COMMENT '栏目权限',
  `color` varchar(255) DEFAULT NULL COMMENT '颜色',
  `create_time` int(11) DEFAULT NULL COMMENT '创建时间',
  `delete_time` int(11) DEFAULT NULL COMMENT '软删除标识',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 ROW_FORMAT=DYNAMIC COMMENT='用户组表';

-- ----------------------------
-- Records of sa_admin_group
-- ----------------------------
BEGIN;
INSERT INTO `sa_admin_group` (`id`, `pid`, `jobid`, `title`, `alias`, `type`, `status`, `content`, `rules`, `cates`, `color`, `create_time`, `delete_time`) VALUES (1, 0, 1, '超级管理员', 'admin', 1, 1, '网站超级管理员组的', '100,107,108,109,110,111,112', NULL, 'layui-bg-blue', 1607832158, NULL);
INSERT INTO `sa_admin_group` (`id`, `pid`, `jobid`, `title`, `alias`, `type`, `status`, `content`, `rules`, `cates`, `color`, `create_time`, `delete_time`) VALUES (2, 1, 2, '网站编辑', 'editor', 1, 1, '负责公司软文的编写', '100,107,108,109,110,111,112', '5', 'layui-bg-cyan', 1607832158, NULL);
COMMIT;

-- ----------------------------
-- Table structure for sa_admin_log
-- ----------------------------
DROP TABLE IF EXISTS `sa_admin_log`;
CREATE TABLE `sa_admin_log` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '访问ID',
  `name` varchar(60) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '账号',
  `nickname` varchar(60) COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '用户昵称',
  `user_ip` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '用户 IP',
  `user_agent` varchar(512) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '浏览器 UA',
  `user_os` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '操作系统',
  `user_browser` varchar(120) COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '浏览器',
  `status` int(1) DEFAULT '0' COMMENT '登录状态',
  `error` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '错误信息',
  `update_time` int(11) unsigned DEFAULT NULL COMMENT '更新时间',
  `create_time` int(11) DEFAULT NULL COMMENT '登录时间',
  PRIMARY KEY (`id`) USING BTREE,
  KEY `user_ip` (`user_ip`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=43 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC COMMENT='用户登录记录表';

-- ----------------------------
-- Records of sa_admin_log
-- ----------------------------
BEGIN;
INSERT INTO `sa_admin_log` (`id`, `name`, `nickname`, `user_ip`, `user_agent`, `user_os`, `user_browser`, `status`, `error`, `update_time`, `create_time`) VALUES (39, 'admin', '超级管理员', '127.0.0.1', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/134.0.0.0 Safari/537.36', 'Macintosh', 'Chrome/134.0.0.0 Safari/537.36', 1, '登录成功', 1742311684, 1742311684);
INSERT INTO `sa_admin_log` (`id`, `name`, `nickname`, `user_ip`, `user_agent`, `user_os`, `user_browser`, `status`, `error`, `update_time`, `create_time`) VALUES (40, 'admin', '超级管理员', '127.0.0.1', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/134.0.0.0 Safari/537.36', 'Macintosh', 'Chrome/134.0.0.0 Safari/537.36', 0, '用户名或密码错误', 1743088932, 1743088932);
INSERT INTO `sa_admin_log` (`id`, `name`, `nickname`, `user_ip`, `user_agent`, `user_os`, `user_browser`, `status`, `error`, `update_time`, `create_time`) VALUES (41, 'admin', '超级管理员', '127.0.0.1', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/134.0.0.0 Safari/537.36', 'Macintosh', 'Chrome/134.0.0.0 Safari/537.36', 1, '登录成功', 1743088960, 1743088960);
INSERT INTO `sa_admin_log` (`id`, `name`, `nickname`, `user_ip`, `user_agent`, `user_os`, `user_browser`, `status`, `error`, `update_time`, `create_time`) VALUES (42, 'admin', '超级管理员', '127.0.0.1', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/135.0.0.0 Safari/537.36', 'Macintosh', 'Chrome/135.0.0.0 Safari/537.36', 1, '登录成功', 1744295582, 1744295582);
COMMIT;

-- ----------------------------
-- Table structure for sa_admin_notice
-- ----------------------------
DROP TABLE IF EXISTS `sa_admin_notice`;
CREATE TABLE `sa_admin_notice` (
  `id` int(11) unsigned NOT NULL AUTO_INCREMENT COMMENT '主键',
  `type` enum('notice','message','todo') DEFAULT 'notice' COMMENT '消息类型',
  `admin_id` int(11) NOT NULL COMMENT '管理员ID',
  `title` varchar(255) DEFAULT NULL COMMENT '消息标题',
  `content` text NOT NULL COMMENT '消息内容',
  `send_id` int(11) unsigned DEFAULT '0' COMMENT '发送者ID',
  `send_ip` varchar(64) DEFAULT '10.10.11.22' COMMENT '发送者IP地址',
  `is_system` int(1) unsigned DEFAULT '0' COMMENT '是否为系统消息',
  `push` int(1) unsigned DEFAULT '0' COMMENT '推送状态',
  `status` int(1) unsigned DEFAULT '0' COMMENT '消息状态',
  `create_time` int(11) DEFAULT NULL COMMENT '创建时间',
  `delete_time` int(11) DEFAULT NULL COMMENT '软删除标识',
  PRIMARY KEY (`id`) USING BTREE,
  KEY `id` (`id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 ROW_FORMAT=DYNAMIC COMMENT='管理员消息表';

-- ----------------------------
-- Records of sa_admin_notice
-- ----------------------------
BEGIN;
INSERT INTO `sa_admin_notice` (`id`, `type`, `admin_id`, `title`, `content`, `send_id`, `send_ip`, `is_system`, `push`, `status`, `create_time`, `delete_time`) VALUES (1, 'notice', 1, '系统通知', '您有新的通知内容', 0, '10.10.11.22', 0, 0, 1, 1668249585, NULL);
INSERT INTO `sa_admin_notice` (`id`, `type`, `admin_id`, `title`, `content`, `send_id`, `send_ip`, `is_system`, `push`, `status`, `create_time`, `delete_time`) VALUES (2, 'message', 1, '请注意查收短消息', '听说你又接了一个大项目', 2, '10.10.11.22', 0, 0, 1, 1668323353, NULL);
INSERT INTO `sa_admin_notice` (`id`, `type`, `admin_id`, `title`, `content`, `send_id`, `send_ip`, `is_system`, `push`, `status`, `create_time`, `delete_time`) VALUES (3, 'todo', 1, '您有一项待办', '请完成项目的迭代工作与BUG修复', 0, '10.10.11.22', 0, 0, 3, 1668393025, NULL);
INSERT INTO `sa_admin_notice` (`id`, `type`, `admin_id`, `title`, `content`, `send_id`, `send_ip`, `is_system`, `push`, `status`, `create_time`, `delete_time`) VALUES (4, 'message', 2, '来自其他管理员的消息', '您好，我是另外一个管理员，在生产环境请修改我的密码', 1, '127.0.0.1', 0, 0, 0, 1688263509, NULL);
COMMIT;

-- ----------------------------
-- Table structure for sa_admin_rules
-- ----------------------------
DROP TABLE IF EXISTS `sa_admin_rules`;
CREATE TABLE `sa_admin_rules` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT COMMENT '主键',
  `pid` int(11) NOT NULL DEFAULT '0' COMMENT '父栏目id',
  `title` char(20) NOT NULL DEFAULT '' COMMENT '菜单标题',
  `router` char(80) NOT NULL DEFAULT '' COMMENT '路由地址',
  `alias` varchar(110) DEFAULT NULL COMMENT '权限标识',
  `type` tinyint(1) NOT NULL DEFAULT '1' COMMENT '菜单，按钮，接口，系统',
  `note` varchar(64) DEFAULT NULL COMMENT '备注信息',
  `condition` char(160) DEFAULT '' COMMENT '正则表达式',
  `sort` int(10) unsigned DEFAULT NULL COMMENT '排序',
  `icon` varchar(64) DEFAULT NULL COMMENT '图标',
  `auth` tinyint(4) DEFAULT '1' COMMENT '状态',
  `status` tinyint(1) unsigned DEFAULT '1' COMMENT '状态码',
  `isSystem` tinyint(3) unsigned DEFAULT '0' COMMENT '系统级,只可手动操作',
  `update_time` int(11) DEFAULT '0' COMMENT '添加时间',
  `create_time` int(11) DEFAULT NULL COMMENT '创建时间',
  `delete_time` int(11) DEFAULT NULL COMMENT '软删除标识',
  PRIMARY KEY (`id`) USING BTREE,
  KEY `id` (`id`) USING BTREE,
  KEY `sort` (`sort`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=136 DEFAULT CHARSET=utf8mb4 ROW_FORMAT=DYNAMIC COMMENT='菜单权限表';

-- ----------------------------
-- Records of sa_admin_rules
-- ----------------------------
BEGIN;
INSERT INTO `sa_admin_rules` (`id`, `pid`, `title`, `router`, `alias`, `type`, `note`, `condition`, `sort`, `icon`, `auth`, `status`, `isSystem`, `update_time`, `create_time`, `delete_time`) VALUES (1, 0, 'Dashboard', 'Dashboard', 'Dashboard', 0, '', '', 1, 'layui-icon-home', 0, 1, 0, 1688348880, 1688348880, NULL);
INSERT INTO `sa_admin_rules` (`id`, `pid`, `title`, `router`, `alias`, `type`, `note`, `condition`, `sort`, `icon`, `auth`, `status`, `isSystem`, `update_time`, `create_time`, `delete_time`) VALUES (2, 1, '控制台', '/index/console', 'index:console', 0, '', '', 2, '', 0, 1, 0, 1688348881, 1688348881, NULL);
INSERT INTO `sa_admin_rules` (`id`, `pid`, `title`, `router`, `alias`, `type`, `note`, `condition`, `sort`, `icon`, `auth`, `status`, `isSystem`, `update_time`, `create_time`, `delete_time`) VALUES (3, 1, '分析页', '/Index/analysis', 'Index:analysis', 0, '', '', 3, '', 0, 1, 0, 1688348881, 1688348881, NULL);
INSERT INTO `sa_admin_rules` (`id`, `pid`, `title`, `router`, `alias`, `type`, `note`, `condition`, `sort`, `icon`, `auth`, `status`, `isSystem`, `update_time`, `create_time`, `delete_time`) VALUES (4, 1, '监控页', '/Index/monitor', 'Index:monitor', 0, '', '', 4, '', 0, 1, 0, 1688348881, 1688348881, NULL);
INSERT INTO `sa_admin_rules` (`id`, `pid`, `title`, `router`, `alias`, `type`, `note`, `condition`, `sort`, `icon`, `auth`, `status`, `isSystem`, `update_time`, `create_time`, `delete_time`) VALUES (5, 0, '系统管理', 'System', 'System', 0, '', '', 5, 'layui-icon-set-fill', 0, 1, 0, 1688348881, 1688348881, NULL);
INSERT INTO `sa_admin_rules` (`id`, `pid`, `title`, `router`, `alias`, `type`, `note`, `condition`, `sort`, `icon`, `auth`, `status`, `isSystem`, `update_time`, `create_time`, `delete_time`) VALUES (6, 5, '基本设置', '/Index/baseCfg', 'Index:baseCfg', 0, '', '', 6, '', 1, 1, 0, 1688348881, 1688348881, NULL);
INSERT INTO `sa_admin_rules` (`id`, `pid`, `title`, `router`, `alias`, `type`, `note`, `condition`, `sort`, `icon`, `auth`, `status`, `isSystem`, `update_time`, `create_time`, `delete_time`) VALUES (7, 6, '修改配置', '/Index/baseSet', 'Index:baseSet', 2, '', '', 7, '', 1, 1, 0, 1688348881, 1688348881, NULL);
INSERT INTO `sa_admin_rules` (`id`, `pid`, `title`, `router`, `alias`, `type`, `note`, `condition`, `sort`, `icon`, `auth`, `status`, `isSystem`, `update_time`, `create_time`, `delete_time`) VALUES (8, 6, 'FTP接口', '/Index/testFtp', 'Index:testFtp', 2, '', '', 8, '', 0, 1, 0, 1688348881, 1688348881, NULL);
INSERT INTO `sa_admin_rules` (`id`, `pid`, `title`, `router`, `alias`, `type`, `note`, `condition`, `sort`, `icon`, `auth`, `status`, `isSystem`, `update_time`, `create_time`, `delete_time`) VALUES (9, 6, '邮件接口', '/Index/testEmail', 'Index:testEmail', 2, '', '', 9, '', 0, 1, 0, 1688348881, 1688348881, NULL);
INSERT INTO `sa_admin_rules` (`id`, `pid`, `title`, `router`, `alias`, `type`, `note`, `condition`, `sort`, `icon`, `auth`, `status`, `isSystem`, `update_time`, `create_time`, `delete_time`) VALUES (10, 6, '缓存接口', '/Index/testcache', 'Index:testcache', 2, '', '', 10, '', 0, 1, 0, 1688348881, 1688348881, NULL);
INSERT INTO `sa_admin_rules` (`id`, `pid`, `title`, `router`, `alias`, `type`, `note`, `condition`, `sort`, `icon`, `auth`, `status`, `isSystem`, `update_time`, `create_time`, `delete_time`) VALUES (11, 5, '用户管理', '/system/Admin/index', 'system:Admin:index', 0, '', '', 11, '', 1, 1, 0, 1688348881, 1688348881, NULL);
INSERT INTO `sa_admin_rules` (`id`, `pid`, `title`, `router`, `alias`, `type`, `note`, `condition`, `sort`, `icon`, `auth`, `status`, `isSystem`, `update_time`, `create_time`, `delete_time`) VALUES (12, 11, '查看', '/system/Admin/index', 'system:Admin:index', 1, '', '', 12, '', 1, 1, 0, 1688348881, 1688348881, NULL);
INSERT INTO `sa_admin_rules` (`id`, `pid`, `title`, `router`, `alias`, `type`, `note`, `condition`, `sort`, `icon`, `auth`, `status`, `isSystem`, `update_time`, `create_time`, `delete_time`) VALUES (13, 11, '添加', '/system/Admin/add', 'system:Admin:add', 1, '', '', 13, '', 1, 1, 0, 1688348881, 1688348881, NULL);
INSERT INTO `sa_admin_rules` (`id`, `pid`, `title`, `router`, `alias`, `type`, `note`, `condition`, `sort`, `icon`, `auth`, `status`, `isSystem`, `update_time`, `create_time`, `delete_time`) VALUES (14, 11, '编辑', '/system/Admin/edit', 'system:Admin:edit', 1, '', '', 14, '', 1, 1, 0, 1688348881, 1688348881, NULL);
INSERT INTO `sa_admin_rules` (`id`, `pid`, `title`, `router`, `alias`, `type`, `note`, `condition`, `sort`, `icon`, `auth`, `status`, `isSystem`, `update_time`, `create_time`, `delete_time`) VALUES (15, 11, '删除', '/system/Admin/del', 'system:Admin:del', 1, '', '', 15, '', 1, 1, 0, 1688348881, 1688348881, NULL);
INSERT INTO `sa_admin_rules` (`id`, `pid`, `title`, `router`, `alias`, `type`, `note`, `condition`, `sort`, `icon`, `auth`, `status`, `isSystem`, `update_time`, `create_time`, `delete_time`) VALUES (16, 11, '状态', '/system/Admin/status', 'system:Admin:status', 2, '', '', 16, '', 1, 1, 0, 1688348881, 1688348881, NULL);
INSERT INTO `sa_admin_rules` (`id`, `pid`, `title`, `router`, `alias`, `type`, `note`, `condition`, `sort`, `icon`, `auth`, `status`, `isSystem`, `update_time`, `create_time`, `delete_time`) VALUES (17, 11, '编辑权限', '/system/Admin/editrules', 'system:Admin:editrules', 2, '', '', 17, '', 1, 1, 0, 1688348882, 1688348882, NULL);
INSERT INTO `sa_admin_rules` (`id`, `pid`, `title`, `router`, `alias`, `type`, `note`, `condition`, `sort`, `icon`, `auth`, `status`, `isSystem`, `update_time`, `create_time`, `delete_time`) VALUES (18, 11, '编辑栏目', '/system/Admin/editcates', 'system:Admin:editcates', 2, '', '', 18, '', 1, 1, 0, 1688348882, 1688348882, NULL);
INSERT INTO `sa_admin_rules` (`id`, `pid`, `title`, `router`, `alias`, `type`, `note`, `condition`, `sort`, `icon`, `auth`, `status`, `isSystem`, `update_time`, `create_time`, `delete_time`) VALUES (19, 11, '获取权限', '/system/Admin/getRuleCateTree', 'system:Admin:getRuleCateTree', 2, '', '', 20, '', 0, 1, 0, 1688348882, 1688348882, NULL);
INSERT INTO `sa_admin_rules` (`id`, `pid`, `title`, `router`, `alias`, `type`, `note`, `condition`, `sort`, `icon`, `auth`, `status`, `isSystem`, `update_time`, `create_time`, `delete_time`) VALUES (20, 11, '数据接口', '/system/Admin/getPermissions', 'system:Admin:getPermissions', 3, '', '', 26, '', 0, 1, 0, 1688348882, 1688348882, NULL);
INSERT INTO `sa_admin_rules` (`id`, `pid`, `title`, `router`, `alias`, `type`, `note`, `condition`, `sort`, `icon`, `auth`, `status`, `isSystem`, `update_time`, `create_time`, `delete_time`) VALUES (21, 11, '即时接口', '/system/Admin/instant', 'system:Admin:instant', 2, '', '', 254, '', 0, 1, 0, 1688348882, 1688348882, NULL);
INSERT INTO `sa_admin_rules` (`id`, `pid`, `title`, `router`, `alias`, `type`, `note`, `condition`, `sort`, `icon`, `auth`, `status`, `isSystem`, `update_time`, `create_time`, `delete_time`) VALUES (22, 5, '用户中心', '/system/Admin/center', 'system:Admin:center', 0, '', '', 27, '', 0, 1, 0, 1688348882, 1688348882, NULL);
INSERT INTO `sa_admin_rules` (`id`, `pid`, `title`, `router`, `alias`, `type`, `note`, `condition`, `sort`, `icon`, `auth`, `status`, `isSystem`, `update_time`, `create_time`, `delete_time`) VALUES (23, 22, '系统模板', '/system/Admin/theme', 'system:Admin:theme', 2, '', '', 28, '', 0, 1, 0, 1688348882, 1688348882, NULL);
INSERT INTO `sa_admin_rules` (`id`, `pid`, `title`, `router`, `alias`, `type`, `note`, `condition`, `sort`, `icon`, `auth`, `status`, `isSystem`, `update_time`, `create_time`, `delete_time`) VALUES (24, 22, '修改资料', '/system/Admin/modify', 'system:Admin:modify', 2, '', '', 30, '', 0, 1, 0, 1688348882, 1688348882, NULL);
INSERT INTO `sa_admin_rules` (`id`, `pid`, `title`, `router`, `alias`, `type`, `note`, `condition`, `sort`, `icon`, `auth`, `status`, `isSystem`, `update_time`, `create_time`, `delete_time`) VALUES (25, 22, '修改密码', '/system/Admin/pwd', 'system:Admin:pwd', 2, '', '', 31, '', 0, 1, 0, 1688348882, 1688348882, NULL);
INSERT INTO `sa_admin_rules` (`id`, `pid`, `title`, `router`, `alias`, `type`, `note`, `condition`, `sort`, `icon`, `auth`, `status`, `isSystem`, `update_time`, `create_time`, `delete_time`) VALUES (26, 22, '系统语言', '/system/Admin/language', 'system:Admin:language', 2, '', '', 32, '', 0, 1, 0, 1688348882, 1688348882, NULL);
INSERT INTO `sa_admin_rules` (`id`, `pid`, `title`, `router`, `alias`, `type`, `note`, `condition`, `sort`, `icon`, `auth`, `status`, `isSystem`, `update_time`, `create_time`, `delete_time`) VALUES (27, 22, '清理缓存', '/system/Admin/clear', 'system:Admin:clear', 2, '', '', 33, '', 0, 1, 0, 1688348882, 1688348882, NULL);
INSERT INTO `sa_admin_rules` (`id`, `pid`, `title`, `router`, `alias`, `type`, `note`, `condition`, `sort`, `icon`, `auth`, `status`, `isSystem`, `update_time`, `create_time`, `delete_time`) VALUES (28, 5, '消息中心', '/system/AdminNotice/index', 'system:AdminNotice:index', 0, '', '', 28, '', 0, 1, 0, 1688348882, 1688348882, NULL);
INSERT INTO `sa_admin_rules` (`id`, `pid`, `title`, `router`, `alias`, `type`, `note`, `condition`, `sort`, `icon`, `auth`, `status`, `isSystem`, `update_time`, `create_time`, `delete_time`) VALUES (29, 28, '我的消息', '/system/AdminNotice/bells', 'system:AdminNotice:bells', 2, '', '', 148, '', 0, 1, 0, 1688348882, 1688348882, NULL);
INSERT INTO `sa_admin_rules` (`id`, `pid`, `title`, `router`, `alias`, `type`, `note`, `condition`, `sort`, `icon`, `auth`, `status`, `isSystem`, `update_time`, `create_time`, `delete_time`) VALUES (30, 28, '分类消息', '/system/AdminNotice/getBells', 'system:AdminNotice:getBells', 2, '', '', 149, '', 0, 1, 0, 1688348882, 1688348882, NULL);
INSERT INTO `sa_admin_rules` (`id`, `pid`, `title`, `router`, `alias`, `type`, `note`, `condition`, `sort`, `icon`, `auth`, `status`, `isSystem`, `update_time`, `create_time`, `delete_time`) VALUES (31, 28, '阅读消息', '/system/AdminNotice/read', 'system:AdminNotice:read', 2, '', '', 150, '', 0, 1, 0, 1688348882, 1688348882, NULL);
INSERT INTO `sa_admin_rules` (`id`, `pid`, `title`, `router`, `alias`, `type`, `note`, `condition`, `sort`, `icon`, `auth`, `status`, `isSystem`, `update_time`, `create_time`, `delete_time`) VALUES (32, 28, '创建消息', '/system/AdminNotice/add', 'system:AdminNotice:add', 2, '', '', 151, '', 0, 1, 0, 1688348882, 1688348882, NULL);
INSERT INTO `sa_admin_rules` (`id`, `pid`, `title`, `router`, `alias`, `type`, `note`, `condition`, `sort`, `icon`, `auth`, `status`, `isSystem`, `update_time`, `create_time`, `delete_time`) VALUES (33, 28, '清空消息', '/system.AdminNotice/clear', 'system.AdminNotice:clear', 2, '', '', 152, '', 0, 1, 0, 1688348882, 1688348882, NULL);
INSERT INTO `sa_admin_rules` (`id`, `pid`, `title`, `router`, `alias`, `type`, `note`, `condition`, `sort`, `icon`, `auth`, `status`, `isSystem`, `update_time`, `create_time`, `delete_time`) VALUES (34, 28, '设置已读', '/system/AdminNotice/readAll', 'system:AdminNotice:readAll', 2, '', '', 153, '', 0, 1, 0, 1688348882, 1688348882, NULL);
INSERT INTO `sa_admin_rules` (`id`, `pid`, `title`, `router`, `alias`, `type`, `note`, `condition`, `sort`, `icon`, `auth`, `status`, `isSystem`, `update_time`, `create_time`, `delete_time`) VALUES (35, 28, '删除消息', '/system/AdminNotice/del', 'system:AdminNotice:del', 2, '', '', 154, '', 0, 1, 0, 1688348882, 1688348882, NULL);
INSERT INTO `sa_admin_rules` (`id`, `pid`, `title`, `router`, `alias`, `type`, `note`, `condition`, `sort`, `icon`, `auth`, `status`, `isSystem`, `update_time`, `create_time`, `delete_time`) VALUES (36, 5, '角色管理', '/system/AdminGroup/index', 'system:AdminGroup:index', 0, '', '', 34, '', 1, 1, 0, 1688348883, 1688348883, NULL);
INSERT INTO `sa_admin_rules` (`id`, `pid`, `title`, `router`, `alias`, `type`, `note`, `condition`, `sort`, `icon`, `auth`, `status`, `isSystem`, `update_time`, `create_time`, `delete_time`) VALUES (37, 36, '查看', '/system/AdminGroup/index', 'system:AdminGroup:index', 1, '', '', 35, '', 1, 1, 0, 1688348883, 1688348883, NULL);
INSERT INTO `sa_admin_rules` (`id`, `pid`, `title`, `router`, `alias`, `type`, `note`, `condition`, `sort`, `icon`, `auth`, `status`, `isSystem`, `update_time`, `create_time`, `delete_time`) VALUES (38, 36, '添加', '/system/AdminGroup/add', 'system:AdminGroup:add', 1, '', '', 36, '', 1, 1, 0, 1688348883, 1688348883, NULL);
INSERT INTO `sa_admin_rules` (`id`, `pid`, `title`, `router`, `alias`, `type`, `note`, `condition`, `sort`, `icon`, `auth`, `status`, `isSystem`, `update_time`, `create_time`, `delete_time`) VALUES (39, 36, '编辑', '/system/AdminGroup/edit', 'system:AdminGroup:edit', 1, '', '', 37, '', 1, 1, 0, 1688348883, 1688348883, NULL);
INSERT INTO `sa_admin_rules` (`id`, `pid`, `title`, `router`, `alias`, `type`, `note`, `condition`, `sort`, `icon`, `auth`, `status`, `isSystem`, `update_time`, `create_time`, `delete_time`) VALUES (40, 36, '删除', '/system/AdminGroup/del', 'system:AdminGroup:del', 1, '', '', 38, '', 1, 1, 0, 1688348883, 1688348883, NULL);
INSERT INTO `sa_admin_rules` (`id`, `pid`, `title`, `router`, `alias`, `type`, `note`, `condition`, `sort`, `icon`, `auth`, `status`, `isSystem`, `update_time`, `create_time`, `delete_time`) VALUES (41, 36, '状态', '/system/AdminGroup/status', 'system:AdminGroup:status', 2, '', '', 39, '', 1, 1, 0, 1688348883, 1688348883, NULL);
INSERT INTO `sa_admin_rules` (`id`, `pid`, `title`, `router`, `alias`, `type`, `note`, `condition`, `sort`, `icon`, `auth`, `status`, `isSystem`, `update_time`, `create_time`, `delete_time`) VALUES (42, 36, '编辑权限', '/system/AdminGroup/editrules', 'system:AdminGroup:editrules', 2, '', '', 40, '', 1, 1, 0, 1688348883, 1688348883, NULL);
INSERT INTO `sa_admin_rules` (`id`, `pid`, `title`, `router`, `alias`, `type`, `note`, `condition`, `sort`, `icon`, `auth`, `status`, `isSystem`, `update_time`, `create_time`, `delete_time`) VALUES (43, 36, '编辑栏目', '/system/AdminGroup/editcates', 'system:AdminGroup:editcates', 2, '', '', 41, '', 1, 1, 0, 1688348883, 1688348883, NULL);
INSERT INTO `sa_admin_rules` (`id`, `pid`, `title`, `router`, `alias`, `type`, `note`, `condition`, `sort`, `icon`, `auth`, `status`, `isSystem`, `update_time`, `create_time`, `delete_time`) VALUES (44, 36, '获取权限', '/system/AdminGroup/getRuleCateTree', 'system:AdminGroup:getRuleCateTree', 2, '', '', 147, '', 1, 1, 0, 1688348883, 1688348883, NULL);
INSERT INTO `sa_admin_rules` (`id`, `pid`, `title`, `router`, `alias`, `type`, `note`, `condition`, `sort`, `icon`, `auth`, `status`, `isSystem`, `update_time`, `create_time`, `delete_time`) VALUES (45, 5, '菜单管理', '/system/AdminRules/index', 'system:AdminRules:index', 0, '', '', 42, '', 1, 1, 0, 1688348883, 1688348883, NULL);
INSERT INTO `sa_admin_rules` (`id`, `pid`, `title`, `router`, `alias`, `type`, `note`, `condition`, `sort`, `icon`, `auth`, `status`, `isSystem`, `update_time`, `create_time`, `delete_time`) VALUES (46, 45, '查询', '/system/AdminRules/index', 'system:AdminRules:index', 1, '', '', 43, NULL, 1, 1, 0, 1688348883, 1688348883, NULL);
INSERT INTO `sa_admin_rules` (`id`, `pid`, `title`, `router`, `alias`, `type`, `note`, `condition`, `sort`, `icon`, `auth`, `status`, `isSystem`, `update_time`, `create_time`, `delete_time`) VALUES (47, 45, '添加', '/system/AdminRules/add', 'system:AdminRules:add', 1, '', '', 44, NULL, 1, 1, 0, 1688348883, 1688348883, NULL);
INSERT INTO `sa_admin_rules` (`id`, `pid`, `title`, `router`, `alias`, `type`, `note`, `condition`, `sort`, `icon`, `auth`, `status`, `isSystem`, `update_time`, `create_time`, `delete_time`) VALUES (48, 45, '编辑', '/system/AdminRules/edit', 'system:AdminRules:edit', 1, '', '', 45, NULL, 1, 1, 0, 1688348883, 1688348883, NULL);
INSERT INTO `sa_admin_rules` (`id`, `pid`, `title`, `router`, `alias`, `type`, `note`, `condition`, `sort`, `icon`, `auth`, `status`, `isSystem`, `update_time`, `create_time`, `delete_time`) VALUES (49, 45, '删除', '/system/AdminRules/del', 'system:AdminRules:del', 1, '', '', 46, NULL, 1, 1, 0, 1688348883, 1688348883, NULL);
INSERT INTO `sa_admin_rules` (`id`, `pid`, `title`, `router`, `alias`, `type`, `note`, `condition`, `sort`, `icon`, `auth`, `status`, `isSystem`, `update_time`, `create_time`, `delete_time`) VALUES (50, 45, '状态', '/system/AdminRules/status', 'system:AdminRules:status', 2, '', '', 47, NULL, 1, 1, 0, 1688348883, 1688348883, NULL);
INSERT INTO `sa_admin_rules` (`id`, `pid`, `title`, `router`, `alias`, `type`, `note`, `condition`, `sort`, `icon`, `auth`, `status`, `isSystem`, `update_time`, `create_time`, `delete_time`) VALUES (51, 5, '操作日志', '/system/SystemLog/index', 'system:SystemLog:index', 0, '', '', 48, '', 1, 1, 0, 1688348883, 1688348883, NULL);
INSERT INTO `sa_admin_rules` (`id`, `pid`, `title`, `router`, `alias`, `type`, `note`, `condition`, `sort`, `icon`, `auth`, `status`, `isSystem`, `update_time`, `create_time`, `delete_time`) VALUES (52, 51, '查询', '/system/SystemLog/index', 'system:SystemLog:index', 1, '', '', 49, '', 1, 1, 0, 1688348883, 1688348883, NULL);
INSERT INTO `sa_admin_rules` (`id`, `pid`, `title`, `router`, `alias`, `type`, `note`, `condition`, `sort`, `icon`, `auth`, `status`, `isSystem`, `update_time`, `create_time`, `delete_time`) VALUES (53, 5, '登录日志', '/system/LoginLog/index', 'system:LoginLog:index', 0, '', '', 50, '', 1, 1, 0, 1688348883, 1688348883, NULL);
INSERT INTO `sa_admin_rules` (`id`, `pid`, `title`, `router`, `alias`, `type`, `note`, `condition`, `sort`, `icon`, `auth`, `status`, `isSystem`, `update_time`, `create_time`, `delete_time`) VALUES (54, 53, '添加', '/system/LoginLog/add', 'system:LoginLog:add', 1, '', '', 51, NULL, 1, 1, 0, 1688348883, 1688348883, NULL);
INSERT INTO `sa_admin_rules` (`id`, `pid`, `title`, `router`, `alias`, `type`, `note`, `condition`, `sort`, `icon`, `auth`, `status`, `isSystem`, `update_time`, `create_time`, `delete_time`) VALUES (55, 53, '编辑', '/system/LoginLog/edit', 'system:LoginLog:edit', 1, '', '', 52, NULL, 1, 1, 0, 1688348884, 1688348884, NULL);
INSERT INTO `sa_admin_rules` (`id`, `pid`, `title`, `router`, `alias`, `type`, `note`, `condition`, `sort`, `icon`, `auth`, `status`, `isSystem`, `update_time`, `create_time`, `delete_time`) VALUES (56, 53, '删除', '/system/LoginLog/del', 'system:LoginLog:del', 1, '', '', 53, NULL, 1, 1, 0, 1688348884, 1688348884, NULL);
INSERT INTO `sa_admin_rules` (`id`, `pid`, `title`, `router`, `alias`, `type`, `note`, `condition`, `sort`, `icon`, `auth`, `status`, `isSystem`, `update_time`, `create_time`, `delete_time`) VALUES (57, 53, '状态', '/system/LoginLog/status', 'system:LoginLog:status', 1, '', '', 54, NULL, 1, 1, 0, 1688348884, 1688348884, NULL);
INSERT INTO `sa_admin_rules` (`id`, `pid`, `title`, `router`, `alias`, `type`, `note`, `condition`, `sort`, `icon`, `auth`, `status`, `isSystem`, `update_time`, `create_time`, `delete_time`) VALUES (58, 0, '高级管理', 'Management', 'Management', 0, '', '', 55, 'layui-icon-engine', 1, 1, 0, 1688348884, 1688348884, NULL);
INSERT INTO `sa_admin_rules` (`id`, `pid`, `title`, `router`, `alias`, `type`, `note`, `condition`, `sort`, `icon`, `auth`, `status`, `isSystem`, `update_time`, `create_time`, `delete_time`) VALUES (59, 58, '公司管理', '/system/Company/index', 'system:Company:index', 0, '', '', 56, '', 1, 1, 0, 1688348884, 1688348884, NULL);
INSERT INTO `sa_admin_rules` (`id`, `pid`, `title`, `router`, `alias`, `type`, `note`, `condition`, `sort`, `icon`, `auth`, `status`, `isSystem`, `update_time`, `create_time`, `delete_time`) VALUES (60, 59, '查看', '/system/Company/index', 'system:Company:index', 1, '', '', 57, '', 1, 1, 0, 1688348884, 1688348884, NULL);
INSERT INTO `sa_admin_rules` (`id`, `pid`, `title`, `router`, `alias`, `type`, `note`, `condition`, `sort`, `icon`, `auth`, `status`, `isSystem`, `update_time`, `create_time`, `delete_time`) VALUES (61, 59, '添加', '/system/Company/add', 'system:Company:add', 1, '', '', 58, '', 1, 1, 0, 1688348884, 1688348884, NULL);
INSERT INTO `sa_admin_rules` (`id`, `pid`, `title`, `router`, `alias`, `type`, `note`, `condition`, `sort`, `icon`, `auth`, `status`, `isSystem`, `update_time`, `create_time`, `delete_time`) VALUES (62, 59, '编辑', '/system/Company/edit', 'system:Company:edit', 1, '', '', 59, '', 1, 1, 0, 1688348884, 1688348884, NULL);
INSERT INTO `sa_admin_rules` (`id`, `pid`, `title`, `router`, `alias`, `type`, `note`, `condition`, `sort`, `icon`, `auth`, `status`, `isSystem`, `update_time`, `create_time`, `delete_time`) VALUES (63, 59, '删除', '/system/Company/del', 'system:Company:del', 1, '', '', 60, '', 1, 1, 0, 1688348884, 1688348884, NULL);
INSERT INTO `sa_admin_rules` (`id`, `pid`, `title`, `router`, `alias`, `type`, `note`, `condition`, `sort`, `icon`, `auth`, `status`, `isSystem`, `update_time`, `create_time`, `delete_time`) VALUES (64, 59, '状态', '/system/Company/status', 'system:Company:status', 2, '', '', 61, '', 1, 1, 0, 1688348884, 1688348884, NULL);
INSERT INTO `sa_admin_rules` (`id`, `pid`, `title`, `router`, `alias`, `type`, `note`, `condition`, `sort`, `icon`, `auth`, `status`, `isSystem`, `update_time`, `create_time`, `delete_time`) VALUES (65, 58, '部门管理', '/system/Department/index', 'system:Department:index', 0, '', '', 62, '', 1, 1, 0, 1688348884, 1688348884, NULL);
INSERT INTO `sa_admin_rules` (`id`, `pid`, `title`, `router`, `alias`, `type`, `note`, `condition`, `sort`, `icon`, `auth`, `status`, `isSystem`, `update_time`, `create_time`, `delete_time`) VALUES (66, 65, '查看', '/system/Department/index', 'system:Department:index', 1, '', '', 63, '', 1, 1, 0, 1688348884, 1688348884, NULL);
INSERT INTO `sa_admin_rules` (`id`, `pid`, `title`, `router`, `alias`, `type`, `note`, `condition`, `sort`, `icon`, `auth`, `status`, `isSystem`, `update_time`, `create_time`, `delete_time`) VALUES (67, 65, '添加', '/system/Department/add', 'system:Department:add', 1, '', '', 64, '', 1, 1, 0, 1688348884, 1688348884, NULL);
INSERT INTO `sa_admin_rules` (`id`, `pid`, `title`, `router`, `alias`, `type`, `note`, `condition`, `sort`, `icon`, `auth`, `status`, `isSystem`, `update_time`, `create_time`, `delete_time`) VALUES (68, 65, '编辑', '/system/Department/edit', 'system:Department:edit', 1, '', '', 65, '', 1, 1, 0, 1688348884, 1688348884, NULL);
INSERT INTO `sa_admin_rules` (`id`, `pid`, `title`, `router`, `alias`, `type`, `note`, `condition`, `sort`, `icon`, `auth`, `status`, `isSystem`, `update_time`, `create_time`, `delete_time`) VALUES (69, 65, '删除', '/system/Department/del', 'system:Department:del', 1, '', '', 66, '', 1, 1, 0, 1688348884, 1688348884, NULL);
INSERT INTO `sa_admin_rules` (`id`, `pid`, `title`, `router`, `alias`, `type`, `note`, `condition`, `sort`, `icon`, `auth`, `status`, `isSystem`, `update_time`, `create_time`, `delete_time`) VALUES (70, 65, '状态', '/system/Department/status', 'system:Department:status', 2, '', '', 67, '', 1, 1, 0, 1688348884, 1688348884, NULL);
INSERT INTO `sa_admin_rules` (`id`, `pid`, `title`, `router`, `alias`, `type`, `note`, `condition`, `sort`, `icon`, `auth`, `status`, `isSystem`, `update_time`, `create_time`, `delete_time`) VALUES (71, 58, '岗位管理', '/system/Jobs/index', 'system:Jobs:index', 0, '', '', 68, '', 1, 1, 0, 1688348884, 1688348884, NULL);
INSERT INTO `sa_admin_rules` (`id`, `pid`, `title`, `router`, `alias`, `type`, `note`, `condition`, `sort`, `icon`, `auth`, `status`, `isSystem`, `update_time`, `create_time`, `delete_time`) VALUES (72, 71, '查看', '/system/Jobs/index', 'system:Jobs:index', 1, '', '', 69, '', 1, 1, 0, 1688348884, 1688348884, NULL);
INSERT INTO `sa_admin_rules` (`id`, `pid`, `title`, `router`, `alias`, `type`, `note`, `condition`, `sort`, `icon`, `auth`, `status`, `isSystem`, `update_time`, `create_time`, `delete_time`) VALUES (73, 71, '添加', '/system/Jobs/add', 'system:Jobs:add', 1, '', '', 70, '', 1, 1, 0, 1688348885, 1688348885, NULL);
INSERT INTO `sa_admin_rules` (`id`, `pid`, `title`, `router`, `alias`, `type`, `note`, `condition`, `sort`, `icon`, `auth`, `status`, `isSystem`, `update_time`, `create_time`, `delete_time`) VALUES (74, 71, '编辑', '/system/Jobs/edit', 'system:Jobs:edit', 1, '', '', 71, '', 1, 1, 0, 1688348885, 1688348885, NULL);
INSERT INTO `sa_admin_rules` (`id`, `pid`, `title`, `router`, `alias`, `type`, `note`, `condition`, `sort`, `icon`, `auth`, `status`, `isSystem`, `update_time`, `create_time`, `delete_time`) VALUES (75, 71, '删除', '/system/Jobs/del', 'system:Jobs:del', 1, '', '', 72, '', 1, 1, 0, 1688348885, 1688348885, NULL);
INSERT INTO `sa_admin_rules` (`id`, `pid`, `title`, `router`, `alias`, `type`, `note`, `condition`, `sort`, `icon`, `auth`, `status`, `isSystem`, `update_time`, `create_time`, `delete_time`) VALUES (76, 71, '状态', '/system/Jobs/status', 'system:Jobs:status', 2, '', '', 73, '', 1, 1, 0, 1688348885, 1688348885, NULL);
INSERT INTO `sa_admin_rules` (`id`, `pid`, `title`, `router`, `alias`, `type`, `note`, `condition`, `sort`, `icon`, `auth`, `status`, `isSystem`, `update_time`, `create_time`, `delete_time`) VALUES (77, 58, '字典设置', '/system/Dictionary/index', 'system:Dictionary:index', 0, '', '', 74, '', 1, 1, 0, 1688348885, 1688348885, NULL);
INSERT INTO `sa_admin_rules` (`id`, `pid`, `title`, `router`, `alias`, `type`, `note`, `condition`, `sort`, `icon`, `auth`, `status`, `isSystem`, `update_time`, `create_time`, `delete_time`) VALUES (78, 77, '查看', '/system/Dictionary/index', 'system:Dictionary:index', 1, '', '', 75, '', 1, 1, 0, 1688348885, 1688348885, NULL);
INSERT INTO `sa_admin_rules` (`id`, `pid`, `title`, `router`, `alias`, `type`, `note`, `condition`, `sort`, `icon`, `auth`, `status`, `isSystem`, `update_time`, `create_time`, `delete_time`) VALUES (79, 77, '添加', '/system/Dictionary/add', 'system:Dictionary:add', 1, '', '', 76, '', 1, 1, 0, 1688348885, 1688348885, NULL);
INSERT INTO `sa_admin_rules` (`id`, `pid`, `title`, `router`, `alias`, `type`, `note`, `condition`, `sort`, `icon`, `auth`, `status`, `isSystem`, `update_time`, `create_time`, `delete_time`) VALUES (80, 77, '编辑', '/system/Dictionary/edit', 'system:Dictionary:edit', 1, '', '', 77, '', 1, 1, 0, 1688348885, 1688348885, NULL);
INSERT INTO `sa_admin_rules` (`id`, `pid`, `title`, `router`, `alias`, `type`, `note`, `condition`, `sort`, `icon`, `auth`, `status`, `isSystem`, `update_time`, `create_time`, `delete_time`) VALUES (81, 77, '删除', '/system/Dictionary/del', 'system:Dictionary:del', 1, '', '', 78, '', 1, 1, 0, 1688348885, 1688348885, NULL);
INSERT INTO `sa_admin_rules` (`id`, `pid`, `title`, `router`, `alias`, `type`, `note`, `condition`, `sort`, `icon`, `auth`, `status`, `isSystem`, `update_time`, `create_time`, `delete_time`) VALUES (82, 77, '状态', '/system/Dictionary/status', 'system:Dictionary:status', 2, '', '', 79, '', 1, 1, 0, 1688348885, 1688348885, NULL);
INSERT INTO `sa_admin_rules` (`id`, `pid`, `title`, `router`, `alias`, `type`, `note`, `condition`, `sort`, `icon`, `auth`, `status`, `isSystem`, `update_time`, `create_time`, `delete_time`) VALUES (83, 58, '附件管理', '/system/Attachment/index', 'system:Attachment:index', 0, '', '', 80, '', 1, 1, 0, 1688348885, 1688348885, NULL);
INSERT INTO `sa_admin_rules` (`id`, `pid`, `title`, `router`, `alias`, `type`, `note`, `condition`, `sort`, `icon`, `auth`, `status`, `isSystem`, `update_time`, `create_time`, `delete_time`) VALUES (84, 83, '查看', '/system/Attachment/index', 'system:Attachment:index', 1, '', '', 81, '', 1, 1, 0, 1688348885, 1688348885, NULL);
INSERT INTO `sa_admin_rules` (`id`, `pid`, `title`, `router`, `alias`, `type`, `note`, `condition`, `sort`, `icon`, `auth`, `status`, `isSystem`, `update_time`, `create_time`, `delete_time`) VALUES (85, 83, '编辑', '/system/Attachment/edit', 'system:Attachment:edit', 1, '', '', 82, '', 1, 1, 0, 1688348885, 1688348885, NULL);
INSERT INTO `sa_admin_rules` (`id`, `pid`, `title`, `router`, `alias`, `type`, `note`, `condition`, `sort`, `icon`, `auth`, `status`, `isSystem`, `update_time`, `create_time`, `delete_time`) VALUES (86, 83, '删除', '/system/Attachment/del', 'system:Attachment:del', 1, '', '', 83, '', 1, 1, 0, 1688348885, 1688348885, NULL);
INSERT INTO `sa_admin_rules` (`id`, `pid`, `title`, `router`, `alias`, `type`, `note`, `condition`, `sort`, `icon`, `auth`, `status`, `isSystem`, `update_time`, `create_time`, `delete_time`) VALUES (87, 83, '附件上传', '/Ajax/upload', 'Ajax:upload', 2, '', '', 84, '', 0, 1, 0, 1688348885, 1688348885, NULL);
INSERT INTO `sa_admin_rules` (`id`, `pid`, `title`, `router`, `alias`, `type`, `note`, `condition`, `sort`, `icon`, `auth`, `status`, `isSystem`, `update_time`, `create_time`, `delete_time`) VALUES (88, 83, '远程下载', '/Ajax/getImage', 'Ajax:getImage', 2, '', '', 85, '', 0, 1, 0, 1688348885, 1688348885, NULL);
INSERT INTO `sa_admin_rules` (`id`, `pid`, `title`, `router`, `alias`, `type`, `note`, `condition`, `sort`, `icon`, `auth`, `status`, `isSystem`, `update_time`, `create_time`, `delete_time`) VALUES (89, 0, '插件应用', 'Plugin', 'Plugin', 0, '', '', 85, 'layui-icon-component', 1, 1, 0, 1688348885, 1688348885, NULL);
INSERT INTO `sa_admin_rules` (`id`, `pid`, `title`, `router`, `alias`, `type`, `note`, `condition`, `sort`, `icon`, `auth`, `status`, `isSystem`, `update_time`, `create_time`, `delete_time`) VALUES (90, 89, '插件管理', '/system/Plugin/index', 'system:Plugin:index', 0, '', '', 86, '', 1, 1, 0, 1688348886, 1688348886, NULL);
INSERT INTO `sa_admin_rules` (`id`, `pid`, `title`, `router`, `alias`, `type`, `note`, `condition`, `sort`, `icon`, `auth`, `status`, `isSystem`, `update_time`, `create_time`, `delete_time`) VALUES (91, 90, '查看', '/system/Plugin/index', 'system:Plugin:index', 1, '', '', 87, '', 1, 1, 0, 1688348886, 1688348886, NULL);
INSERT INTO `sa_admin_rules` (`id`, `pid`, `title`, `router`, `alias`, `type`, `note`, `condition`, `sort`, `icon`, `auth`, `status`, `isSystem`, `update_time`, `create_time`, `delete_time`) VALUES (92, 90, '安装', '/system/Plugin/install', 'system:Plugin:install', 1, '', '', 88, '', 1, 1, 0, 1688348886, 1688348886, NULL);
INSERT INTO `sa_admin_rules` (`id`, `pid`, `title`, `router`, `alias`, `type`, `note`, `condition`, `sort`, `icon`, `auth`, `status`, `isSystem`, `update_time`, `create_time`, `delete_time`) VALUES (93, 90, '卸载', '/system/Plugin/uninstall', 'system:Plugin:uninstall', 1, '', '', 89, '', 1, 1, 0, 1688348886, 1688348886, NULL);
INSERT INTO `sa_admin_rules` (`id`, `pid`, `title`, `router`, `alias`, `type`, `note`, `condition`, `sort`, `icon`, `auth`, `status`, `isSystem`, `update_time`, `create_time`, `delete_time`) VALUES (94, 90, '配置', '/system/Plugin/config', 'system:Plugin:config', 1, '', '', 90, '', 1, 1, 0, 1688348886, 1688348886, NULL);
INSERT INTO `sa_admin_rules` (`id`, `pid`, `title`, `router`, `alias`, `type`, `note`, `condition`, `sort`, `icon`, `auth`, `status`, `isSystem`, `update_time`, `create_time`, `delete_time`) VALUES (95, 90, '状态', '/system/Plugin/status', 'system:Plugin:status', 2, '', '', 91, '', 1, 1, 0, 1688348886, 1688348886, NULL);
INSERT INTO `sa_admin_rules` (`id`, `pid`, `title`, `router`, `alias`, `type`, `note`, `condition`, `sort`, `icon`, `auth`, `status`, `isSystem`, `update_time`, `create_time`, `delete_time`) VALUES (96, 90, '升级', '/system/Plugin/upgrade', 'system:Plugin:upgrade', 2, '', '', 92, '', 1, 1, 0, 1688348886, 1688348886, NULL);
INSERT INTO `sa_admin_rules` (`id`, `pid`, `title`, `router`, `alias`, `type`, `note`, `condition`, `sort`, `icon`, `auth`, `status`, `isSystem`, `update_time`, `create_time`, `delete_time`) VALUES (97, 90, '数据表', '/system/Plugin/tables', 'system:Plugin:tables', 2, '', '', 93, '', 0, 1, 0, 1688348886, 1688348886, NULL);
INSERT INTO `sa_admin_rules` (`id`, `pid`, `title`, `router`, `alias`, `type`, `note`, `condition`, `sort`, `icon`, `auth`, `status`, `isSystem`, `update_time`, `create_time`, `delete_time`) VALUES (98, 89, '占位菜单', '#', '#', 0, '', '', 94, '', 1, 0, 1, 1688348886, 1688348886, NULL);
INSERT INTO `sa_admin_rules` (`id`, `pid`, `title`, `router`, `alias`, `type`, `note`, `condition`, `sort`, `icon`, `auth`, `status`, `isSystem`, `update_time`, `create_time`, `delete_time`) VALUES (99, 98, '查看', '#0', '0', 1, '', '', 95, '', 1, 0, 0, 1688348886, 1688348886, NULL);
INSERT INTO `sa_admin_rules` (`id`, `pid`, `title`, `router`, `alias`, `type`, `note`, `condition`, `sort`, `icon`, `auth`, `status`, `isSystem`, `update_time`, `create_time`, `delete_time`) VALUES (100, 98, '安装', '#1', '1', 1, '', '', 96, '', 1, 0, 0, 1688348886, 1688348886, NULL);
INSERT INTO `sa_admin_rules` (`id`, `pid`, `title`, `router`, `alias`, `type`, `note`, `condition`, `sort`, `icon`, `auth`, `status`, `isSystem`, `update_time`, `create_time`, `delete_time`) VALUES (101, 98, '卸载', '#2', '2', 1, '', '', 97, '', 1, 0, 0, 1688348886, 1688348886, NULL);
INSERT INTO `sa_admin_rules` (`id`, `pid`, `title`, `router`, `alias`, `type`, `note`, `condition`, `sort`, `icon`, `auth`, `status`, `isSystem`, `update_time`, `create_time`, `delete_time`) VALUES (102, 98, '预留1', '#3', '3', 1, '', '', 98, '', 1, 0, 0, 1688348887, 1688348887, NULL);
INSERT INTO `sa_admin_rules` (`id`, `pid`, `title`, `router`, `alias`, `type`, `note`, `condition`, `sort`, `icon`, `auth`, `status`, `isSystem`, `update_time`, `create_time`, `delete_time`) VALUES (103, 98, '预留2', '#4', '4', 2, '', '', 99, '', 1, 0, 0, 1688348887, 1688348887, NULL);
INSERT INTO `sa_admin_rules` (`id`, `pid`, `title`, `router`, `alias`, `type`, `note`, `condition`, `sort`, `icon`, `auth`, `status`, `isSystem`, `update_time`, `create_time`, `delete_time`) VALUES (104, 0, '会员管理', 'User', 'User', 0, '', '', 100, 'layui-icon-user', 1, 1, 0, 1688348887, 1688348887, NULL);
INSERT INTO `sa_admin_rules` (`id`, `pid`, `title`, `router`, `alias`, `type`, `note`, `condition`, `sort`, `icon`, `auth`, `status`, `isSystem`, `update_time`, `create_time`, `delete_time`) VALUES (105, 104, '会员管理', '/system/User/index', 'system:User:index', 0, '', '', 101, '', 1, 1, 0, 1688348887, 1688348887, NULL);
INSERT INTO `sa_admin_rules` (`id`, `pid`, `title`, `router`, `alias`, `type`, `note`, `condition`, `sort`, `icon`, `auth`, `status`, `isSystem`, `update_time`, `create_time`, `delete_time`) VALUES (106, 105, '查看', '/system/User/index', 'system:User:index', 1, '', '', 102, '', 1, 1, 0, 1688348887, 1688348887, NULL);
INSERT INTO `sa_admin_rules` (`id`, `pid`, `title`, `router`, `alias`, `type`, `note`, `condition`, `sort`, `icon`, `auth`, `status`, `isSystem`, `update_time`, `create_time`, `delete_time`) VALUES (107, 105, '添加', '/system/User/add', 'system:User:add', 1, '', '', 103, '', 1, 1, 0, 1688348887, 1688348887, NULL);
INSERT INTO `sa_admin_rules` (`id`, `pid`, `title`, `router`, `alias`, `type`, `note`, `condition`, `sort`, `icon`, `auth`, `status`, `isSystem`, `update_time`, `create_time`, `delete_time`) VALUES (108, 105, '编辑', '/system/User/edit', 'system:User:edit', 1, '', '', 104, '', 1, 1, 0, 1688348887, 1688348887, NULL);
INSERT INTO `sa_admin_rules` (`id`, `pid`, `title`, `router`, `alias`, `type`, `note`, `condition`, `sort`, `icon`, `auth`, `status`, `isSystem`, `update_time`, `create_time`, `delete_time`) VALUES (109, 105, '删除', '/system/User/del', 'system:User:del', 1, '', '', 105, '', 1, 1, 0, 1688348887, 1688348887, NULL);
INSERT INTO `sa_admin_rules` (`id`, `pid`, `title`, `router`, `alias`, `type`, `note`, `condition`, `sort`, `icon`, `auth`, `status`, `isSystem`, `update_time`, `create_time`, `delete_time`) VALUES (110, 105, '状态', '/system/User/status', 'system:User:status', 2, '', '', 106, '', 1, 1, 0, 1688348887, 1688348887, NULL);
INSERT INTO `sa_admin_rules` (`id`, `pid`, `title`, `router`, `alias`, `type`, `note`, `condition`, `sort`, `icon`, `auth`, `status`, `isSystem`, `update_time`, `create_time`, `delete_time`) VALUES (111, 104, '会员组管理', '/system/UserGroup/index', 'system:UserGroup:index', 0, '', '', 119, '', 1, 1, 0, 1688348887, 1688348887, NULL);
INSERT INTO `sa_admin_rules` (`id`, `pid`, `title`, `router`, `alias`, `type`, `note`, `condition`, `sort`, `icon`, `auth`, `status`, `isSystem`, `update_time`, `create_time`, `delete_time`) VALUES (112, 111, '查看', '/system/UserGroup/index', 'system:UserGroup:index', 1, '', '', 120, '', 1, 1, 0, 1688348887, 1688348887, NULL);
INSERT INTO `sa_admin_rules` (`id`, `pid`, `title`, `router`, `alias`, `type`, `note`, `condition`, `sort`, `icon`, `auth`, `status`, `isSystem`, `update_time`, `create_time`, `delete_time`) VALUES (113, 111, '添加', '/system/UserGroup/add', 'system:UserGroup:add', 1, '', '', 121, '', 1, 1, 0, 1688348887, 1688348887, NULL);
INSERT INTO `sa_admin_rules` (`id`, `pid`, `title`, `router`, `alias`, `type`, `note`, `condition`, `sort`, `icon`, `auth`, `status`, `isSystem`, `update_time`, `create_time`, `delete_time`) VALUES (114, 111, '编辑', '/system/UserGroup/edit', 'system:UserGroup:edit', 1, '', '', 122, '', 1, 1, 0, 1688348887, 1688348887, NULL);
INSERT INTO `sa_admin_rules` (`id`, `pid`, `title`, `router`, `alias`, `type`, `note`, `condition`, `sort`, `icon`, `auth`, `status`, `isSystem`, `update_time`, `create_time`, `delete_time`) VALUES (115, 111, '删除', '/system/UserGroup/del', 'system:UserGroup:del', 1, '', '', 123, '', 1, 1, 0, 1688348887, 1688348887, NULL);
INSERT INTO `sa_admin_rules` (`id`, `pid`, `title`, `router`, `alias`, `type`, `note`, `condition`, `sort`, `icon`, `auth`, `status`, `isSystem`, `update_time`, `create_time`, `delete_time`) VALUES (116, 111, '状态', '/system/UserGroup/status', 'system:UserGroup:status', 2, '', '', 124, '', 1, 1, 0, 1688348887, 1688348887, NULL);
INSERT INTO `sa_admin_rules` (`id`, `pid`, `title`, `router`, `alias`, `type`, `note`, `condition`, `sort`, `icon`, `auth`, `status`, `isSystem`, `update_time`, `create_time`, `delete_time`) VALUES (117, 0, '开发助手', '/developer', 'developer', 0, 'developer', '', 117, 'fa-plug', 1, 1, 0, 1742311735, 1742311735, NULL);
INSERT INTO `sa_admin_rules` (`id`, `pid`, `title`, `router`, `alias`, `type`, `note`, `condition`, `sort`, `icon`, `auth`, `status`, `isSystem`, `update_time`, `create_time`, `delete_time`) VALUES (118, 117, '插件开发', '/developer/Plugin/index', 'developer:Plugin:index', 0, 'developer', '', 118, '', 1, 1, 0, 1742311735, 1742311735, NULL);
INSERT INTO `sa_admin_rules` (`id`, `pid`, `title`, `router`, `alias`, `type`, `note`, `condition`, `sort`, `icon`, `auth`, `status`, `isSystem`, `update_time`, `create_time`, `delete_time`) VALUES (119, 117, '代码生成', '/developer/Generate/index', 'developer:Generate:index', 0, 'developer', '', 119, '', 1, 1, 0, 1742311736, 1742311736, NULL);
INSERT INTO `sa_admin_rules` (`id`, `pid`, `title`, `router`, `alias`, `type`, `note`, `condition`, `sort`, `icon`, `auth`, `status`, `isSystem`, `update_time`, `create_time`, `delete_time`) VALUES (120, 0, '开发示例', '/developer/Example/', 'developer:Example:', 0, 'developer', '', 120, 'fa-gitlab', 1, 1, 0, 1742311736, 1742311736, NULL);
INSERT INTO `sa_admin_rules` (`id`, `pid`, `title`, `router`, `alias`, `type`, `note`, `condition`, `sort`, `icon`, `auth`, `status`, `isSystem`, `update_time`, `create_time`, `delete_time`) VALUES (121, 120, '基础表单', '/developer/Example/index', 'developer:Example:index', 0, 'developer', '', 121, '', 1, 1, 0, 1742311736, 1742311736, NULL);
INSERT INTO `sa_admin_rules` (`id`, `pid`, `title`, `router`, `alias`, `type`, `note`, `condition`, `sort`, `icon`, `auth`, `status`, `isSystem`, `update_time`, `create_time`, `delete_time`) VALUES (122, 120, '数据表格', '/developer/Example/table', 'developer:Example:table', 0, 'developer', '', 122, '', 1, 1, 0, 1742311736, 1742311736, NULL);
INSERT INTO `sa_admin_rules` (`id`, `pid`, `title`, `router`, `alias`, `type`, `note`, `condition`, `sort`, `icon`, `auth`, `status`, `isSystem`, `update_time`, `create_time`, `delete_time`) VALUES (123, 120, '卡片列表', '/developer/Example/card', 'developer:Example:card', 0, 'developer', '', 123, '', 1, 1, 0, 1742311736, 1742311736, NULL);
INSERT INTO `sa_admin_rules` (`id`, `pid`, `title`, `router`, `alias`, `type`, `note`, `condition`, `sort`, `icon`, `auth`, `status`, `isSystem`, `update_time`, `create_time`, `delete_time`) VALUES (124, 120, '统计图表', '/developer/Example/echarts', 'developer:Example:echarts', 0, 'developer', '', 124, '', 1, 1, 0, 1742311736, 1742311736, NULL);
INSERT INTO `sa_admin_rules` (`id`, `pid`, `title`, `router`, `alias`, `type`, `note`, `condition`, `sort`, `icon`, `auth`, `status`, `isSystem`, `update_time`, `create_time`, `delete_time`) VALUES (125, 120, '组件示例', '/developer/Example/component', 'developer:Example:component', 0, 'developer', '', 125, '', 1, 1, 0, 1742311736, 1742311736, NULL);
INSERT INTO `sa_admin_rules` (`id`, `pid`, `title`, `router`, `alias`, `type`, `note`, `condition`, `sort`, `icon`, `auth`, `status`, `isSystem`, `update_time`, `create_time`, `delete_time`) VALUES (126, 120, '文本编辑器', '/developer/Example/editor', 'developer:Example:editor', 0, 'developer', '', 126, '', 1, 1, 0, 1742311736, 1742311736, NULL);
INSERT INTO `sa_admin_rules` (`id`, `pid`, `title`, `router`, `alias`, `type`, `note`, `condition`, `sort`, `icon`, `auth`, `status`, `isSystem`, `update_time`, `create_time`, `delete_time`) VALUES (127, 120, '常规辅助元素', '/developer/Example/auxiliar', 'developer:Example:auxiliar', 0, 'developer', '', 127, '', 1, 1, 0, 1742311736, 1742311736, NULL);
INSERT INTO `sa_admin_rules` (`id`, `pid`, `title`, `router`, `alias`, `type`, `note`, `condition`, `sort`, `icon`, `auth`, `status`, `isSystem`, `update_time`, `create_time`, `delete_time`) VALUES (128, 0, '测试插件', '/demo/Index/index', 'demo:Index:index', 0, 'demo', '', 128, 'layui-icon-app', 1, 1, 0, 1742311740, 1742311740, NULL);
INSERT INTO `sa_admin_rules` (`id`, `pid`, `title`, `router`, `alias`, `type`, `note`, `condition`, `sort`, `icon`, `auth`, `status`, `isSystem`, `update_time`, `create_time`, `delete_time`) VALUES (129, 128, '查看', '/demo/Index/index', 'demo:Index:index', 1, 'demo', '', 129, NULL, 1, 1, 0, 1742311740, 1742311740, NULL);
INSERT INTO `sa_admin_rules` (`id`, `pid`, `title`, `router`, `alias`, `type`, `note`, `condition`, `sort`, `icon`, `auth`, `status`, `isSystem`, `update_time`, `create_time`, `delete_time`) VALUES (130, 128, '添加', '/demo/Index/add', 'demo:Index:add', 1, 'demo', '', 130, NULL, 1, 1, 0, 1742311740, 1742311740, NULL);
INSERT INTO `sa_admin_rules` (`id`, `pid`, `title`, `router`, `alias`, `type`, `note`, `condition`, `sort`, `icon`, `auth`, `status`, `isSystem`, `update_time`, `create_time`, `delete_time`) VALUES (131, 128, '编辑', '/demo/Indexx/edit', 'demo:Indexx:edit', 1, 'demo', '', 131, NULL, 1, 1, 0, 1742311740, 1742311740, NULL);
INSERT INTO `sa_admin_rules` (`id`, `pid`, `title`, `router`, `alias`, `type`, `note`, `condition`, `sort`, `icon`, `auth`, `status`, `isSystem`, `update_time`, `create_time`, `delete_time`) VALUES (132, 128, '运行', '/demo/Index/execute', 'demo:Index:execute', 1, 'demo', '', 132, NULL, 1, 1, 0, 1742311740, 1742311740, NULL);
INSERT INTO `sa_admin_rules` (`id`, `pid`, `title`, `router`, `alias`, `type`, `note`, `condition`, `sort`, `icon`, `auth`, `status`, `isSystem`, `update_time`, `create_time`, `delete_time`) VALUES (133, 128, '删除', '/demo/Indexx/del', 'demo:Indexx:del', 1, 'demo', '', 133, NULL, 1, 1, 0, 1742311740, 1742311740, NULL);
INSERT INTO `sa_admin_rules` (`id`, `pid`, `title`, `router`, `alias`, `type`, `note`, `condition`, `sort`, `icon`, `auth`, `status`, `isSystem`, `update_time`, `create_time`, `delete_time`) VALUES (134, 0, '数据备份', '/database/index', 'database:index', 0, 'database', '', 134, 'fa-database', 1, 1, 0, 1742311747, 1742311747, NULL);
INSERT INTO `sa_admin_rules` (`id`, `pid`, `title`, `router`, `alias`, `type`, `note`, `condition`, `sort`, `icon`, `auth`, `status`, `isSystem`, `update_time`, `create_time`, `delete_time`) VALUES (135, 134, '备份配置', '/database/Index/config', 'database:Index:config', 1, 'database', '', 135, NULL, 1, 1, 0, 1742311747, 1742311747, NULL);
COMMIT;

-- ----------------------------
-- Table structure for sa_attachment
-- ----------------------------
DROP TABLE IF EXISTS `sa_attachment`;
CREATE TABLE `sa_attachment` (
  `id` int(20) unsigned NOT NULL AUTO_INCREMENT COMMENT 'ID',
  `type` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '类别',
  `url` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '物理路径',
  `extension` varchar(30) COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '文件后缀',
  `filename` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '文件名称',
  `filesize` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '文件大小',
  `mimetype` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT 'mime类型',
  `sha1` varchar(40) COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '文件 sha1编码',
  `user_id` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '会员ID',
  `admin_id` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '管理员ID',
  `update_time` int(10) DEFAULT NULL COMMENT '更新时间',
  `create_time` int(10) DEFAULT NULL COMMENT '创建日期',
  PRIMARY KEY (`id`) USING BTREE,
  KEY `extension` (`extension`) USING BTREE,
  KEY `filename` (`filename`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC COMMENT='附件表';

-- ----------------------------
-- Records of sa_attachment
-- ----------------------------
BEGIN;
COMMIT;

-- ----------------------------
-- Table structure for sa_ceshi
-- ----------------------------
DROP TABLE IF EXISTS `sa_ceshi`;
CREATE TABLE `sa_ceshi` (
  `id` int(11) unsigned NOT NULL AUTO_INCREMENT COMMENT 'ID',
  `name` varchar(255) DEFAULT NULL COMMENT '姓名;权栈',
  `sex` int(1) DEFAULT NULL COMMENT '性别',
  `avatar` varchar(255) DEFAULT NULL COMMENT '头像',
  `hobby` set('write','game','read') DEFAULT '' COMMENT '爱好',
  `text` longtext COMMENT '内容页',
  `age` int(11) DEFAULT NULL COMMENT '年龄',
  `tags` varchar(255) DEFAULT NULL COMMENT '关键词',
  `album` text COMMENT '相册;多文件上传必须为text类型',
  `stars` varchar(255) DEFAULT NULL COMMENT '星级',
  `interest` varchar(255) DEFAULT NULL COMMENT '签名',
  `week` varchar(255) DEFAULT NULL COMMENT '星期',
  `birthday` int(11) DEFAULT NULL COMMENT '生日;必须要int类型',
  `json` json DEFAULT NULL COMMENT '数组',
  `color` varchar(255) DEFAULT NULL COMMENT '色彩',
  `lines` varchar(255) DEFAULT NULL COMMENT '额度',
  `status` int(255) DEFAULT NULL COMMENT '状态',
  `city` varchar(255) DEFAULT NULL COMMENT '城市',
  `content` longtext COMMENT '内容;内容字段必须是longtext类型',
  `update_time` int(11) DEFAULT NULL COMMENT '更新时间',
  `create_time` int(11) DEFAULT NULL COMMENT '创建时间',
  `delete_time` int(11) DEFAULT NULL COMMENT '软删除标识',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 ROW_FORMAT=DYNAMIC;

-- ----------------------------
-- Records of sa_ceshi
-- ----------------------------
BEGIN;
INSERT INTO `sa_ceshi` (`id`, `name`, `sex`, `avatar`, `hobby`, `text`, `age`, `tags`, `album`, `stars`, `interest`, `week`, `birthday`, `json`, `color`, `lines`, `status`, `city`, `content`, `update_time`, `create_time`, `delete_time`) VALUES (1, '张三', 1, '/upload/avatars/f8e34ec67a2a0233_100x100.jpg', 'write,read', NULL, NULL, NULL, 'a:1:{i:0;a:2:{s:3:\"src\";s:44:\"/upload/avatars/f8e34ec67a2a0233_100x100.jpg\";s:5:\"title\";s:0:\"\";}}', '4', NULL, NULL, NULL, '{\"name\": \"hehe\"}', NULL, NULL, NULL, '北戴河区', '# Markdown编辑器\n', 1658058613, 1656980177, NULL);
COMMIT;

-- ----------------------------
-- Table structure for sa_company
-- ----------------------------
DROP TABLE IF EXISTS `sa_company`;
CREATE TABLE `sa_company` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT COMMENT '主键',
  `title` varchar(255) NOT NULL COMMENT '公司名称',
  `alias` varchar(16) NOT NULL COMMENT '公司标识',
  `address` varchar(255) NOT NULL COMMENT '公司地址',
  `postcode` int(11) DEFAULT NULL COMMENT '邮编',
  `contact` varchar(32) DEFAULT NULL COMMENT '联系人',
  `mobile` bigint(20) DEFAULT NULL COMMENT '手机号',
  `phone` varchar(16) DEFAULT NULL COMMENT '联系电话',
  `email` varchar(32) DEFAULT NULL COMMENT '邮箱',
  `blicense` varchar(32) DEFAULT NULL COMMENT '营业执照代码',
  `longitude` varchar(16) DEFAULT NULL COMMENT '地图经度',
  `latitude` varchar(16) DEFAULT NULL COMMENT '地图纬度',
  `create_time` int(11) DEFAULT NULL COMMENT '创建时间',
  `delete_time` int(11) DEFAULT NULL COMMENT '软删除标识',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 ROW_FORMAT=DYNAMIC COMMENT='公司信息表';

-- ----------------------------
-- Records of sa_company
-- ----------------------------
BEGIN;
INSERT INTO `sa_company` (`id`, `title`, `alias`, `address`, `postcode`, `contact`, `mobile`, `phone`, `email`, `blicense`, `longitude`, `latitude`, `create_time`, `delete_time`) VALUES (1, '北京总部技术公司', 'bj', '北京市东城区长安街880号', 10000, '权栈', 15100000001, '010-10000', 'coolsec@foxmail.com', '91130403XXA0AJ7XXM', '01', '02', 1613711884, NULL);
INSERT INTO `sa_company` (`id`, `title`, `alias`, `address`, `postcode`, `contact`, `mobile`, `phone`, `email`, `blicense`, `longitude`, `latitude`, `create_time`, `delete_time`) VALUES (2, '河北分公司', 'hb', '河北省邯郸市丛台区公园路880号', 56000, '权栈', 12345678901, '0310-12345678', 'coolsec@foxmail.com', 'code', ' ', ' ', 1613787702, NULL);
COMMIT;

-- ----------------------------
-- Table structure for sa_config
-- ----------------------------
DROP TABLE IF EXISTS `sa_config`;
CREATE TABLE `sa_config` (
  `id` int(11) unsigned NOT NULL AUTO_INCREMENT COMMENT '主键',
  `name` varchar(255) DEFAULT NULL COMMENT '字段',
  `system` int(1) unsigned DEFAULT '0' COMMENT '系统',
  `group` varchar(255) DEFAULT NULL COMMENT '配置组',
  `type` varchar(255) DEFAULT '' COMMENT '字段类型',
  `value` text NOT NULL COMMENT '字段值',
  `tips` varchar(255) DEFAULT NULL COMMENT '提示信息',
  PRIMARY KEY (`id`) USING BTREE,
  KEY `name` (`name`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=92 DEFAULT CHARSET=utf8mb4 ROW_FORMAT=DYNAMIC COMMENT='系统配置表';

-- ----------------------------
-- Records of sa_config
-- ----------------------------
BEGIN;
INSERT INTO `sa_config` (`id`, `name`, `system`, `group`, `type`, `value`, `tips`) VALUES (1, 'site_name', 1, 'site', 'string', '基于PHP MYSQL的极速后台开发框架', '网站名称');
INSERT INTO `sa_config` (`id`, `name`, `system`, `group`, `type`, `value`, `tips`) VALUES (2, 'site_url', 1, 'site', 'string', 'www.swiftadmin.net', '网站URL');
INSERT INTO `sa_config` (`id`, `name`, `system`, `group`, `type`, `value`, `tips`) VALUES (3, 'site_logo', 1, 'site', 'string', '/static/images/logo.png', '网站logo');
INSERT INTO `sa_config` (`id`, `name`, `system`, `group`, `type`, `value`, `tips`) VALUES (4, 'site_http', 1, 'site', 'string', 'https://www.swiftadmin.net', 'HTTP地址');
INSERT INTO `sa_config` (`id`, `name`, `system`, `group`, `type`, `value`, `tips`) VALUES (5, 'site_state', 1, 'site', 'string', '0', '是否开启手机版');
INSERT INTO `sa_config` (`id`, `name`, `system`, `group`, `type`, `value`, `tips`) VALUES (6, 'site_type', 1, 'site', 'string', '0', '手机版类型');
INSERT INTO `sa_config` (`id`, `name`, `system`, `group`, `type`, `value`, `tips`) VALUES (7, 'site_mobile', 1, 'site', 'string', 'https://m.swiftadmin.net', '手机版地址');
INSERT INTO `sa_config` (`id`, `name`, `system`, `group`, `type`, `value`, `tips`) VALUES (8, 'site_icp', 1, 'site', 'string', '京ICP备13000001号', '备案号');
INSERT INTO `sa_config` (`id`, `name`, `system`, `group`, `type`, `value`, `tips`) VALUES (9, 'site_email', 1, 'site', 'string', 'admin@swiftadmin.net', '站长邮箱');
INSERT INTO `sa_config` (`id`, `name`, `system`, `group`, `type`, `value`, `tips`) VALUES (10, 'site_keyword', 1, 'site', 'string', '网站关键字', '网站关键字');
INSERT INTO `sa_config` (`id`, `name`, `system`, `group`, `type`, `value`, `tips`) VALUES (11, 'site_description', 1, 'site', 'string', '网站描述', '网站描述');
INSERT INTO `sa_config` (`id`, `name`, `system`, `group`, `type`, `value`, `tips`) VALUES (12, 'site_total', 1, 'site', 'string', '', '统计代码');
INSERT INTO `sa_config` (`id`, `name`, `system`, `group`, `type`, `value`, `tips`) VALUES (13, 'site_copyright', 1, 'site', 'string', '版权信息：', '版权信息');
INSERT INTO `sa_config` (`id`, `name`, `system`, `group`, `type`, `value`, `tips`) VALUES (14, 'site_clearLink', 1, 'site', 'string', '0', '清理非本站链接');
INSERT INTO `sa_config` (`id`, `name`, `system`, `group`, `type`, `value`, `tips`) VALUES (15, 'site_status', 1, 'site', 'string', '0', '运营状态');
INSERT INTO `sa_config` (`id`, `name`, `system`, `group`, `type`, `value`, `tips`) VALUES (16, 'site_notice', 1, 'site', 'string', '<p>您要访问的网站出现了问题！</p>', '关闭通知');
INSERT INTO `sa_config` (`id`, `name`, `system`, `group`, `type`, `value`, `tips`) VALUES (17, 'auth_key', 0, NULL, 'string', '38nfCIlkqancd', '授权码');
INSERT INTO `sa_config` (`id`, `name`, `system`, `group`, `type`, `value`, `tips`) VALUES (18, 'auth_code', 0, NULL, 'string', 'wMRkfKO4Lr37HTJQ', '加密KEY');
INSERT INTO `sa_config` (`id`, `name`, `system`, `group`, `type`, `value`, `tips`) VALUES (19, 'system_logs', 0, NULL, 'string', '0', '后台日志');
INSERT INTO `sa_config` (`id`, `name`, `system`, `group`, `type`, `value`, `tips`) VALUES (20, 'system_exception', 0, NULL, 'string', '1', '异常日志');
INSERT INTO `sa_config` (`id`, `name`, `system`, `group`, `type`, `value`, `tips`) VALUES (21, 'cache_status', 0, 'cache', 'string', '1', '缓存状态');
INSERT INTO `sa_config` (`id`, `name`, `system`, `group`, `type`, `value`, `tips`) VALUES (22, 'cache_type', 0, 'cache', 'string', 'redis', '缓存类型');
INSERT INTO `sa_config` (`id`, `name`, `system`, `group`, `type`, `value`, `tips`) VALUES (23, 'cache_time', 0, 'cache', 'string', '6000', '缓存时间');
INSERT INTO `sa_config` (`id`, `name`, `system`, `group`, `type`, `value`, `tips`) VALUES (24, 'cache_host', 0, 'cache', 'string', '127.0.0.1', '服务器IP');
INSERT INTO `sa_config` (`id`, `name`, `system`, `group`, `type`, `value`, `tips`) VALUES (25, 'cache_port', 0, 'cache', 'string', '6379', '端口');
INSERT INTO `sa_config` (`id`, `name`, `system`, `group`, `type`, `value`, `tips`) VALUES (26, 'cache_select', 0, 'cache', 'string', '4', '缓存数据库');
INSERT INTO `sa_config` (`id`, `name`, `system`, `group`, `type`, `value`, `tips`) VALUES (27, 'cache_user', 0, 'cache', 'string', '', '用户名');
INSERT INTO `sa_config` (`id`, `name`, `system`, `group`, `type`, `value`, `tips`) VALUES (28, 'cache_pass', 0, 'cache', 'string', '', '密码');
INSERT INTO `sa_config` (`id`, `name`, `system`, `group`, `type`, `value`, `tips`) VALUES (29, 'upload_path', 0, 'upload', 'string', 'upload', '上传路径');
INSERT INTO `sa_config` (`id`, `name`, `system`, `group`, `type`, `value`, `tips`) VALUES (30, 'upload_style', 0, 'upload', 'string', 'Y-m-d', '文件夹格式');
INSERT INTO `sa_config` (`id`, `name`, `system`, `group`, `type`, `value`, `tips`) VALUES (31, 'upload_class', 0, 'upload', 'array', '{\"images\":\".bmp.jpg.jpeg.png.gif.svg\",\"video\":\".flv.swf.mkv.avi.rm.rmvb.mpeg.mpg.ogg.ogv.mov.wmv.mp4.webm.mp3.wav.mid\",\"document\":\".txt.doc.xls.ppt.docx.xlsx.pptx\",\"files\":\".exe.dll.sys.so.dmg.iso.zip.rar.7z.sql.pem.pdf.psd\"}', '文件分类');
INSERT INTO `sa_config` (`id`, `name`, `system`, `group`, `type`, `value`, `tips`) VALUES (32, 'upload_ftp', 0, 'upload', 'string', '0', 'FTP上传');
INSERT INTO `sa_config` (`id`, `name`, `system`, `group`, `type`, `value`, `tips`) VALUES (33, 'upload_del', 0, 'upload', 'string', '0', '上传后删除');
INSERT INTO `sa_config` (`id`, `name`, `system`, `group`, `type`, `value`, `tips`) VALUES (34, 'upload_ftp_host', 0, 'upload', 'string', '127.0.0.1', 'FTP服务器');
INSERT INTO `sa_config` (`id`, `name`, `system`, `group`, `type`, `value`, `tips`) VALUES (35, 'upload_ftp_port', 0, 'upload', 'string', '26655', 'FTP端口');
INSERT INTO `sa_config` (`id`, `name`, `system`, `group`, `type`, `value`, `tips`) VALUES (36, 'upload_ftp_user', 0, 'upload', 'string', '123123', 'FTP用户名');
INSERT INTO `sa_config` (`id`, `name`, `system`, `group`, `type`, `value`, `tips`) VALUES (37, 'upload_ftp_pass', 0, 'upload', 'string', '5BGMMATwC7mtGp4m', 'FTP密码');
INSERT INTO `sa_config` (`id`, `name`, `system`, `group`, `type`, `value`, `tips`) VALUES (38, 'upload_http_prefix', 0, 'upload', 'string', '', '图片CDN地址');
INSERT INTO `sa_config` (`id`, `name`, `system`, `group`, `type`, `value`, `tips`) VALUES (39, 'upload_chunk_size', 0, 'upload', 'string', '2097152', '文件分片大小 字节');
INSERT INTO `sa_config` (`id`, `name`, `system`, `group`, `type`, `value`, `tips`) VALUES (40, 'upload_thumb', 0, 'upload', 'string', '0', '是否开启缩略图');
INSERT INTO `sa_config` (`id`, `name`, `system`, `group`, `type`, `value`, `tips`) VALUES (41, 'upload_thumb_w', 0, 'upload', 'string', '120', '宽度');
INSERT INTO `sa_config` (`id`, `name`, `system`, `group`, `type`, `value`, `tips`) VALUES (42, 'upload_thumb_h', 0, 'upload', 'string', '140', '高度');
INSERT INTO `sa_config` (`id`, `name`, `system`, `group`, `type`, `value`, `tips`) VALUES (43, 'upload_water', 0, 'upload', 'string', '0', '是否水印');
INSERT INTO `sa_config` (`id`, `name`, `system`, `group`, `type`, `value`, `tips`) VALUES (44, 'upload_water_type', 0, 'upload', 'string', '1', '水印类型');
INSERT INTO `sa_config` (`id`, `name`, `system`, `group`, `type`, `value`, `tips`) VALUES (45, 'upload_water_font', 0, 'upload', 'string', 'www.swiftadmin.net', '水印文字');
INSERT INTO `sa_config` (`id`, `name`, `system`, `group`, `type`, `value`, `tips`) VALUES (46, 'upload_water_size', 0, 'upload', 'string', '20', '字体大小');
INSERT INTO `sa_config` (`id`, `name`, `system`, `group`, `type`, `value`, `tips`) VALUES (47, 'upload_water_color', 0, 'upload', 'string', '#0fbeea', '字体颜色');
INSERT INTO `sa_config` (`id`, `name`, `system`, `group`, `type`, `value`, `tips`) VALUES (48, 'upload_water_pct', 0, 'upload', 'string', '47', '透明度');
INSERT INTO `sa_config` (`id`, `name`, `system`, `group`, `type`, `value`, `tips`) VALUES (49, 'upload_water_img', 0, 'upload', 'string', '/', '图片水印地址');
INSERT INTO `sa_config` (`id`, `name`, `system`, `group`, `type`, `value`, `tips`) VALUES (50, 'upload_water_pos', 0, 'upload', 'string', '9', '水印位置');
INSERT INTO `sa_config` (`id`, `name`, `system`, `group`, `type`, `value`, `tips`) VALUES (51, 'play', 0, NULL, 'array', '{\"play_width\":\"960\",\"play_height\":\"450\",\"play_show\":\"0\",\"play_second\":\"10\",\"play_area\":\"大陆,香港,中国台湾,美国,韩国,日本,泰国,印度,英国,法国,俄罗斯,新加坡,其它\",\"play_year\":\"2022,2021,2020,2019,2018,2017,2016,2015,2014,2013,2012,2011,2010,2009,2008,2007,2006,2005,2004,2003,2002,2001,2000,1999\",\"play_version\":\"高清版,剧场版,抢先版,OVA,TV,影院版\",\"play_language\":\"国语,英语,粤语,韩语,日语,法语,德语,泰语,俄语,其它\",\"play_week\":\"周一,周二,周三,周四,周五,周六,周日\",\"play_playad\":\"http:\\/\\/www.swiftadmin.net\\/api\\/show.html\",\"play_down\":\"http:\\/\\/www.swiftadmin.net\\/api\\/show.html\",\"play_downgorup\":\"http:\\/\\/down.swiftadmin.net\\/\"}', '播放器数据');
INSERT INTO `sa_config` (`id`, `name`, `system`, `group`, `type`, `value`, `tips`) VALUES (52, 'cloud_status', 0, NULL, 'string', '0', '是否开启OSS上传');
INSERT INTO `sa_config` (`id`, `name`, `system`, `group`, `type`, `value`, `tips`) VALUES (53, 'cloud_type', 0, NULL, 'string', 'qcloud_oss', 'OSS上传类型');
INSERT INTO `sa_config` (`id`, `name`, `system`, `group`, `type`, `value`, `tips`) VALUES (54, 'aliyun_oss', 0, NULL, 'array', '{\"accessId\":\"LTAI5tD8a1uQrge6836nfdtH\",\"accessSecret\":\"DUQNpLVvzyY\",\"bucket\":\"bucket\",\"endpoint\":\"oss-cn-beijing.aliyuncs.com\",\"url\":\"http:\\/\\/oss-cn-beijing.aliyuncs.com\"}', '阿里云OSS');
INSERT INTO `sa_config` (`id`, `name`, `system`, `group`, `type`, `value`, `tips`) VALUES (55, 'qcloud_oss', 0, NULL, 'array', '{\"app_id\":\"1252296528\",\"secret_id\":\"LTAI5333k*****NnVMe1vC\",\"secret_key\":\"kFStrm******aJdocxsSScjRt9A\",\"bucket\":\"testpack\",\"region\":\"ap-beijing\",\"url\":\"\"}', '腾讯云OSS');
INSERT INTO `sa_config` (`id`, `name`, `system`, `group`, `type`, `value`, `tips`) VALUES (56, 'email', 0, NULL, 'array', '{\"smtp_debug\":\"0\",\"smtp_host\":\"smtp.163.com\",\"smtp_port\":\"587\",\"smtp_name\":\"管理员\",\"smtp_user\":\"domain@163.com\",\"smtp_pass\":\"KNWSGPUYBMFATCIZ\",\"smtp_test\":\"youremail@foxmail.com\"}', '邮箱配置');
INSERT INTO `sa_config` (`id`, `name`, `system`, `group`, `type`, `value`, `tips`) VALUES (57, 'qq', 0, NULL, 'array', '{\"app_id\":\"\",\"app_key\":\"\",\"callback\":\"\"}', 'QQ登录');
INSERT INTO `sa_config` (`id`, `name`, `system`, `group`, `type`, `value`, `tips`) VALUES (58, 'weixin', 0, NULL, 'array', '{\"app_id\":\"\",\"app_key\":\"\",\"callback\":\"\"}', '微信登录');
INSERT INTO `sa_config` (`id`, `name`, `system`, `group`, `type`, `value`, `tips`) VALUES (59, 'gitee', 0, NULL, 'array', '{\"app_id\":\"\",\"app_key\":\"\",\"callback\":\"\"}', '码云登录');
INSERT INTO `sa_config` (`id`, `name`, `system`, `group`, `type`, `value`, `tips`) VALUES (60, 'weibo', 0, NULL, 'array', '{\"app_id\":\"\",\"app_key\":\"\",\"callback\":\"\"}', '微博登录');
INSERT INTO `sa_config` (`id`, `name`, `system`, `group`, `type`, `value`, `tips`) VALUES (61, 'alipay', 0, NULL, 'array', '{\"mode\":\"0\",\"app_id\":\"2021002***625176\",\"app_public_cert_path\":\"\",\"app_secret_cert\":\"\",\"return_url\":\"\",\"notify_url\":\"\",\"alipay_public_cert_path\":\"\",\"alipay_root_cert_path\":\"\"}', '支付宝');
INSERT INTO `sa_config` (`id`, `name`, `system`, `group`, `type`, `value`, `tips`) VALUES (62, 'wechat', 0, NULL, 'array', '{\"mode\":\"0\",\"mch_id\":\"\",\"mch_secret_key\":\"\",\"mp_app_id\":\"\",\"mini_app_id\":\"\",\"notify_url\":\"\",\"mch_secret_cert\":\"\",\"mch_public_cert_path\":\"\"}', '微信支付');
INSERT INTO `sa_config` (`id`, `name`, `system`, `group`, `type`, `value`, `tips`) VALUES (63, 'smstype', 0, NULL, 'string', 'tensms', '短信类型');
INSERT INTO `sa_config` (`id`, `name`, `system`, `group`, `type`, `value`, `tips`) VALUES (64, 'alisms', 0, NULL, 'array', '{\"app_id\":\"cn-hangzhou\",\"app_sign\":\"河北*****有限公司\",\"access_id\":\"kFStrmkXjHjw9sankaJdoIXXSScjRt9A\",\"access_secret\":\"kFStrmkXjHjw9sankaJdoIXXSScjRt9A\"}', '阿里云短信');
INSERT INTO `sa_config` (`id`, `name`, `system`, `group`, `type`, `value`, `tips`) VALUES (65, 'tensms', 0, NULL, 'array', '{\"app_id\":\"150****8888\",\"app_sign\":\"河北*****有限公司\",\"secret_id\":\"kFStrmkXjHjw9sankaJdoIXXSScjRt9A\",\"secret_key\":\"kFStrmkXjHjw9sankaJdoIXXSScjRt9A\"}', '腾讯云短信');
INSERT INTO `sa_config` (`id`, `name`, `system`, `group`, `type`, `value`, `tips`) VALUES (66, 'mpwechat', 0, NULL, 'array', '{\"app_id\":\"wx********\",\"secret\":\"3d9****2\",\"token\":\"M1qhe****utsreGp6PS\",\"aes_key\":\"wxd****4\"}', '微信公众号');
INSERT INTO `sa_config` (`id`, `name`, `system`, `group`, `type`, `value`, `tips`) VALUES (67, 'user_status', 0, 'user', 'string', '1', '注册状态');
INSERT INTO `sa_config` (`id`, `name`, `system`, `group`, `type`, `value`, `tips`) VALUES (68, 'user_register', 0, 'user', 'string', 'normal', '注册方式');
INSERT INTO `sa_config` (`id`, `name`, `system`, `group`, `type`, `value`, `tips`) VALUES (69, 'user_document', 0, 'user', 'string', '1', '用户投稿');
INSERT INTO `sa_config` (`id`, `name`, `system`, `group`, `type`, `value`, `tips`) VALUES (70, 'user_sensitive', 0, 'user', 'string', '1', '开启违禁词检测');
INSERT INTO `sa_config` (`id`, `name`, `system`, `group`, `type`, `value`, `tips`) VALUES (71, 'user_document_integra', 0, 'user', 'string', '1', '投稿获得积分');
INSERT INTO `sa_config` (`id`, `name`, `system`, `group`, `type`, `value`, `tips`) VALUES (72, 'user_valitime', 0, 'user', 'string', '10', '激活码有效期');
INSERT INTO `sa_config` (`id`, `name`, `system`, `group`, `type`, `value`, `tips`) VALUES (73, 'user_register_second', 0, 'user', 'string', '10', '每日注册');
INSERT INTO `sa_config` (`id`, `name`, `system`, `group`, `type`, `value`, `tips`) VALUES (74, 'user_login_integra', 0, 'user', 'string', '1', '登录获得积分');
INSERT INTO `sa_config` (`id`, `name`, `system`, `group`, `type`, `value`, `tips`) VALUES (75, 'user_spread_integra', 0, 'user', 'string', '1', '推广获得积分');
INSERT INTO `sa_config` (`id`, `name`, `system`, `group`, `type`, `value`, `tips`) VALUES (76, 'user_search_interval', 0, 'user', 'string', '1', '用户搜索间隔');
INSERT INTO `sa_config` (`id`, `name`, `system`, `group`, `type`, `value`, `tips`) VALUES (77, 'user_reg_notallow', 0, 'user', 'string', 'www,bbs,ftp,mail,user,users,admin,administrator', '禁止注册');
INSERT INTO `sa_config` (`id`, `name`, `system`, `group`, `type`, `value`, `tips`) VALUES (78, 'user_form_status', 0, 'user', 'string', '1', '评论开关');
INSERT INTO `sa_config` (`id`, `name`, `system`, `group`, `type`, `value`, `tips`) VALUES (79, 'user_form_check', 0, 'user', 'string', '0', '评论审核');
INSERT INTO `sa_config` (`id`, `name`, `system`, `group`, `type`, `value`, `tips`) VALUES (80, 'user_isLogin', 0, 'user', 'string', '1', '游客评论');
INSERT INTO `sa_config` (`id`, `name`, `system`, `group`, `type`, `value`, `tips`) VALUES (81, 'user_anonymous', 0, 'user', 'string', '0', '匿名评论');
INSERT INTO `sa_config` (`id`, `name`, `system`, `group`, `type`, `value`, `tips`) VALUES (82, 'user_form_second', 0, 'user', 'string', '10', '最大注册');
INSERT INTO `sa_config` (`id`, `name`, `system`, `group`, `type`, `value`, `tips`) VALUES (83, 'user_replace', 0, 'user', 'string', '她妈|它妈|他妈|你妈|去死|贱人', '过滤字符');
INSERT INTO `sa_config` (`id`, `name`, `system`, `group`, `type`, `value`, `tips`) VALUES (84, 'sitemap', 0, NULL, 'array', '', '地图配置');
INSERT INTO `sa_config` (`id`, `name`, `system`, `group`, `type`, `value`, `tips`) VALUES (85, 'rewrite', 0, NULL, 'string', '', 'URL配置');
INSERT INTO `sa_config` (`id`, `name`, `system`, `group`, `type`, `value`, `tips`) VALUES (86, 'database', 0, NULL, 'string', '', '数据库维护');
INSERT INTO `sa_config` (`id`, `name`, `system`, `group`, `type`, `value`, `tips`) VALUES (87, 'variable', 0, NULL, 'array', '{\"test\":\"我是值2\",\"ceshi\":\"我是测试变量的值\"}', '自定义变量');
INSERT INTO `sa_config` (`id`, `name`, `system`, `group`, `type`, `value`, `tips`) VALUES (88, 'param', 0, NULL, 'string', '', '测试代码');
INSERT INTO `sa_config` (`id`, `name`, `system`, `group`, `type`, `value`, `tips`) VALUES (89, 'full_status', 0, NULL, 'string', '0', '全文检索');
INSERT INTO `sa_config` (`id`, `name`, `system`, `group`, `type`, `value`, `tips`) VALUES (90, 'editor', 0, NULL, 'string', 'lay-editor', '编辑器选项');
INSERT INTO `sa_config` (`id`, `name`, `system`, `group`, `type`, `value`, `tips`) VALUES (91, 'minify_page', 0, NULL, 'string', '0', '模板mini压缩');
COMMIT;

-- ----------------------------
-- Table structure for sa_demo
-- ----------------------------
DROP TABLE IF EXISTS `sa_demo`;
CREATE TABLE `sa_demo` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT COMMENT '主键',
  `title` varchar(255) DEFAULT NULL COMMENT '标题',
  `update_time` int(11) DEFAULT NULL COMMENT '更新时间',
  `create_time` int(11) DEFAULT NULL COMMENT '创建时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 ROW_FORMAT=DYNAMIC COMMENT='demo插件数据表';

-- ----------------------------
-- Records of sa_demo
-- ----------------------------
BEGIN;
INSERT INTO `sa_demo` (`id`, `title`, `update_time`, `create_time`) VALUES (1, 'demo插件', 1602812266, 1602812266);
COMMIT;

-- ----------------------------
-- Table structure for sa_department
-- ----------------------------
DROP TABLE IF EXISTS `sa_department`;
CREATE TABLE `sa_department` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT COMMENT '主键',
  `pid` int(11) DEFAULT '0' COMMENT '上级ID',
  `title` varchar(64) NOT NULL COMMENT '部门名称',
  `address` varchar(255) DEFAULT NULL COMMENT '部门区域',
  `head` varchar(64) NOT NULL COMMENT '负责人',
  `mobile` varchar(16) NOT NULL COMMENT '手机号',
  `email` varchar(64) NOT NULL COMMENT '邮箱',
  `content` varchar(255) DEFAULT NULL COMMENT '部门简介',
  `sort` tinyint(4) DEFAULT NULL COMMENT '排序',
  `status` tinyint(1) DEFAULT '1' COMMENT '状态',
  `create_time` int(11) DEFAULT NULL COMMENT '添加时间',
  `delete_time` int(11) DEFAULT NULL COMMENT '软删除标识',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 ROW_FORMAT=DYNAMIC COMMENT='部门管理表';

-- ----------------------------
-- Records of sa_department
-- ----------------------------
BEGIN;
INSERT INTO `sa_department` (`id`, `pid`, `title`, `address`, `head`, `mobile`, `email`, `content`, `sort`, `status`, `create_time`, `delete_time`) VALUES (1, 0, '北京总部', '北京市昌平区体育馆南300米', '秦老板', '1510000001', 'coolsec@foxmail.com', '总部，主要负责广告的营销，策划！', 1, 1, 1611213045, NULL);
INSERT INTO `sa_department` (`id`, `pid`, `title`, `address`, `head`, `mobile`, `email`, `content`, `sort`, `status`, `create_time`, `delete_time`) VALUES (2, 1, '河北分公司', '河北省邯郸市丛台区政府路', '刘备', '15100020003', 'liubei@qq.com', '', 2, 1, 1611227478, NULL);
INSERT INTO `sa_department` (`id`, `pid`, `title`, `address`, `head`, `mobile`, `email`, `content`, `sort`, `status`, `create_time`, `delete_time`) VALUES (3, 2, '市场部', '一楼', '大乔', '15100010003', 'xiaoqiao@foxmail.com', '', 3, 1, 1611228586, NULL);
INSERT INTO `sa_department` (`id`, `pid`, `title`, `address`, `head`, `mobile`, `email`, `content`, `sort`, `status`, `create_time`, `delete_time`) VALUES (4, 2, '开发部', '二楼2', '赵云', '15100010003', 'zhaoyun@shijiazhuang.com', '', 4, 1, 1611228626, NULL);
INSERT INTO `sa_department` (`id`, `pid`, `title`, `address`, `head`, `mobile`, `email`, `content`, `sort`, `status`, `create_time`, `delete_time`) VALUES (5, 2, '营销部', '二楼', '许攸', '15100010003', 'xuyou@henan.com', '', 5, 1, 1611228674, NULL);
COMMIT;

-- ----------------------------
-- Table structure for sa_dictionary
-- ----------------------------
DROP TABLE IF EXISTS `sa_dictionary`;
CREATE TABLE `sa_dictionary` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT COMMENT '主键',
  `pid` int(10) unsigned DEFAULT '0' COMMENT '字典分类id',
  `name` varchar(255) NOT NULL COMMENT '字典名称',
  `value` varchar(255) NOT NULL COMMENT '字典值',
  `sort` int(11) DEFAULT NULL COMMENT '排序号',
  `content` varchar(255) DEFAULT NULL COMMENT '备注信息',
  `isSystem` tinyint(3) unsigned DEFAULT NULL COMMENT '系统级,只可手动操作',
  `update_time` int(11) DEFAULT '0' COMMENT '更新时间',
  `create_time` int(11) DEFAULT '0' COMMENT '创建时间',
  `delete_time` int(11) DEFAULT NULL COMMENT '软删除标识',
  PRIMARY KEY (`id`) USING BTREE,
  KEY `id` (`id`) USING BTREE,
  KEY `pid` (`pid`) USING BTREE,
  KEY `name` (`name`) USING BTREE,
  KEY `value` (`value`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=utf8mb4 ROW_FORMAT=DYNAMIC COMMENT='字典数据表';

-- ----------------------------
-- Records of sa_dictionary
-- ----------------------------
BEGIN;
INSERT INTO `sa_dictionary` (`id`, `pid`, `name`, `value`, `sort`, `content`, `isSystem`, `update_time`, `create_time`, `delete_time`) VALUES (1, 0, '内容属性', 'content', 1, '', 1, 1687140686, 1637738903, NULL);
INSERT INTO `sa_dictionary` (`id`, `pid`, `name`, `value`, `sort`, `content`, `isSystem`, `update_time`, `create_time`, `delete_time`) VALUES (2, 1, '头条', '1', 2, '', 1, 1669690446, 1638093403, NULL);
INSERT INTO `sa_dictionary` (`id`, `pid`, `name`, `value`, `sort`, `content`, `isSystem`, `update_time`, `create_time`, `delete_time`) VALUES (3, 1, '推荐', '2', 3, '', 1, 1669690444, 1638093425, NULL);
INSERT INTO `sa_dictionary` (`id`, `pid`, `name`, `value`, `sort`, `content`, `isSystem`, `update_time`, `create_time`, `delete_time`) VALUES (4, 1, '幻灯', '3', 4, '', 1, 1669690440, 1638093430, NULL);
INSERT INTO `sa_dictionary` (`id`, `pid`, `name`, `value`, `sort`, `content`, `isSystem`, `update_time`, `create_time`, `delete_time`) VALUES (5, 1, '滚动', '4', 5, '', 1, 1669690442, 1638093435, NULL);
INSERT INTO `sa_dictionary` (`id`, `pid`, `name`, `value`, `sort`, `content`, `isSystem`, `update_time`, `create_time`, `delete_time`) VALUES (6, 1, '图文', '5', 6, '', 1, 1638093456, 1638093456, NULL);
INSERT INTO `sa_dictionary` (`id`, `pid`, `name`, `value`, `sort`, `content`, `isSystem`, `update_time`, `create_time`, `delete_time`) VALUES (7, 1, '跳转', '6', 7, '', 1, 1638093435, 1638093435, NULL);
INSERT INTO `sa_dictionary` (`id`, `pid`, `name`, `value`, `sort`, `content`, `isSystem`, `update_time`, `create_time`, `delete_time`) VALUES (8, 0, '友链类型', 'friendlink', 8, '', 1, 1687140689, 1638093456, NULL);
INSERT INTO `sa_dictionary` (`id`, `pid`, `name`, `value`, `sort`, `content`, `isSystem`, `update_time`, `create_time`, `delete_time`) VALUES (9, 8, '资源', '1', 9, '', 1, 1638093430, 1638093430, NULL);
INSERT INTO `sa_dictionary` (`id`, `pid`, `name`, `value`, `sort`, `content`, `isSystem`, `update_time`, `create_time`, `delete_time`) VALUES (10, 8, '社区', '2', 10, '', 1, 1638093435, 1638093435, NULL);
INSERT INTO `sa_dictionary` (`id`, `pid`, `name`, `value`, `sort`, `content`, `isSystem`, `update_time`, `create_time`, `delete_time`) VALUES (11, 8, '合作伙伴', '3', 11, '', 1, 1659450310, 1638093456, NULL);
INSERT INTO `sa_dictionary` (`id`, `pid`, `name`, `value`, `sort`, `content`, `isSystem`, `update_time`, `create_time`, `delete_time`) VALUES (12, 8, '关于我们', '4', 12, '', 1, 1638093461, 1638093461, NULL);
COMMIT;

-- ----------------------------
-- Table structure for sa_generate
-- ----------------------------
DROP TABLE IF EXISTS `sa_generate`;
CREATE TABLE `sa_generate` (
  `id` int(11) unsigned NOT NULL AUTO_INCREMENT COMMENT '主键',
  `title` varchar(255) NOT NULL COMMENT '菜单标题',
  `pid` int(1) unsigned DEFAULT '0' COMMENT '顶级菜单',
  `table` varchar(100) NOT NULL COMMENT '数据库表',
  `force` enum('0','1') DEFAULT '0' COMMENT '强制覆盖',
  `plugin` varchar(100) DEFAULT NULL COMMENT '所属插件',
  `auth` enum('0','1') DEFAULT '1' COMMENT '菜单鉴权',
  `create` enum('0','1') DEFAULT '1' COMMENT '生成菜单',
  `global` int(1) unsigned DEFAULT '0' COMMENT '全局模型',
  `icon` varchar(255) DEFAULT NULL COMMENT '菜单图标',
  `listField` varchar(255) DEFAULT NULL COMMENT '列表字段',
  `controller` varchar(255) DEFAULT NULL COMMENT '控制器',
  `menus` longtext COMMENT '菜单内容',
  `formName` varchar(255) DEFAULT NULL COMMENT '表单名称',
  `formType` enum('0','1') DEFAULT '1' COMMENT '表单类型',
  `formDesign` longtext COMMENT '表单内容',
  `width` varchar(6) DEFAULT NULL COMMENT '表单宽度',
  `height` varchar(6) DEFAULT NULL COMMENT '表单高度',
  `relation` longtext COMMENT '关联数据',
  `status` enum('0','1') DEFAULT '0' COMMENT '生成状态',
  `update_time` int(11) DEFAULT NULL COMMENT '更新时间',
  `create_time` int(11) DEFAULT NULL COMMENT '创建时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 ROW_FORMAT=DYNAMIC COMMENT='代码生成器';

-- ----------------------------
-- Records of sa_generate
-- ----------------------------
BEGIN;
INSERT INTO `sa_generate` (`id`, `title`, `pid`, `table`, `force`, `plugin`, `auth`, `create`, `global`, `icon`, `listField`, `controller`, `menus`, `formName`, `formType`, `formDesign`, `width`, `height`, `relation`, `status`, `update_time`, `create_time`) VALUES (1, '测试代码', 0, 'sa_ceshi', '1', '', '1', '1', 0, 'layui-icon-android', 'name,sex,avatar,hobby,age,tags,stars,city,album,json', '/ceshi/index', 'a:5:{i:0;a:6:{s:5:\"title\";s:6:\"查看\";s:5:\"route\";s:11:\"ceshi:index\";s:6:\"router\";s:12:\"/ceshi/index\";s:8:\"template\";s:6:\"默认\";s:4:\"auth\";s:1:\"1\";s:4:\"type\";s:1:\"1\";}i:1;a:6:{s:5:\"title\";s:6:\"添加\";s:5:\"route\";s:9:\"ceshi:add\";s:6:\"router\";s:10:\"/ceshi/add\";s:8:\"template\";s:6:\"默认\";s:4:\"auth\";s:1:\"1\";s:4:\"type\";s:1:\"1\";}i:2;a:6:{s:5:\"title\";s:6:\"编辑\";s:5:\"route\";s:9:\"ceshi:zdy\";s:6:\"router\";s:10:\"/ceshi/zdy\";s:8:\"template\";s:6:\"默认\";s:4:\"auth\";s:1:\"1\";s:4:\"type\";s:1:\"1\";}i:3;a:6:{s:5:\"title\";s:6:\"删除\";s:5:\"route\";s:14:\"ceshi:xiaoMing\";s:6:\"router\";s:15:\"/ceshi/xiaoMing\";s:8:\"template\";s:6:\"默认\";s:4:\"auth\";s:1:\"1\";s:4:\"type\";s:1:\"2\";}i:4;a:6:{s:5:\"title\";s:6:\"状态\";s:5:\"route\";s:12:\"ceshi:status\";s:6:\"router\";s:13:\"/ceshi/status\";s:8:\"template\";s:6:\"默认\";s:4:\"auth\";s:1:\"1\";s:4:\"type\";s:1:\"2\";}}', 'form', '1', '[{\"index\":0,\"tag\":\"input\",\"label\":\"姓名\",\"name\":\"name\",\"type\":\"text\",\"placeholder\":\"请输入\",\"default\":\"\",\"labelwidth\":\"110\",\"width\":100,\"maxlength\":\"\",\"min\":0,\"max\":0,\"required\":false,\"readonly\":false,\"disabled\":false,\"labelhide\":false,\"lay_verify\":\"\"},{\"index\":2,\"tag\":\"radio\",\"name\":\"sex\",\"label\":\"性别\",\"labelwidth\":110,\"width\":100,\"disabled\":false,\"labelhide\":false,\"options\":[{\"title\":\"男\",\"value\":\"1\",\"checked\":true},{\"title\":\"女\",\"value\":\"0\",\"checked\":false}]},{\"index\":3,\"tag\":\"upload\",\"name\":\"avatar\",\"label\":\"用户头像\",\"uploadtype\":\"images\",\"labelwidth\":110,\"width\":100,\"data_size\":102400,\"data_accept\":\"file\",\"disabled\":false,\"required\":false,\"labelhide\":false},{\"index\":7,\"tag\":\"upload\",\"name\":\"album\",\"label\":\"相册\",\"uploadtype\":\"multiple\",\"labelwidth\":110,\"width\":100,\"data_size\":102400,\"data_accept\":\"file\",\"disabled\":false,\"required\":false,\"labelhide\":false},{\"index\":8,\"tag\":\"rate\",\"name\":\"stars\",\"label\":\"星级\",\"labelwidth\":110,\"width\":100,\"data_default\":1,\"data_length\":5,\"data_half\":false,\"data_theme\":\"#1890ff\",\"readonly\":false,\"labelhide\":false},{\"index\":5,\"tag\":\"cascader\",\"name\":\"city\",\"label\":\"城市\",\"data_value\":\"label\",\"labelwidth\":110,\"width\":100,\"data_parents\":true,\"labelhide\":false},{\"index\":4,\"tag\":\"checkbox\",\"name\":\"hobby\",\"label\":\"爱好\",\"lay_skin\":\"primary\",\"labelwidth\":110,\"width\":100,\"disabled\":false,\"labelhide\":false,\"options\":[{\"title\":\"写作\",\"value\":\"write\",\"checked\":true},{\"title\":\"阅读\",\"value\":\"read\",\"checked\":true},{\"title\":\"游戏\",\"value\":\"game\",\"checked\":false}]},{\"index\":6,\"tag\":\"json\",\"name\":\"json\",\"label\":\"数组组件\",\"labelwidth\":110,\"width\":100,\"labelhide\":false},{\"index\":7,\"tag\":\"editor\",\"name\":\"content\",\"label\":\"编辑器\",\"editorType\":\"lay-editor\",\"labelwidth\":110,\"width\":100,\"labelhide\":false}]', '1200px', '900px', 'a:1:{i:0;a:5:{s:5:\"table\";s:7:\"sa_user\";s:5:\"style\";s:6:\"hasOne\";s:10:\"foreignKey\";s:8:\"group_id\";s:8:\"localKey\";s:2:\"id\";s:13:\"relationField\";s:12:\"group_id,pwd\";}}', '0', 1658227430, 1646395278);
COMMIT;

-- ----------------------------
-- Table structure for sa_jobs
-- ----------------------------
DROP TABLE IF EXISTS `sa_jobs`;
CREATE TABLE `sa_jobs` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT COMMENT '主键',
  `title` varchar(64) NOT NULL COMMENT '岗位名称',
  `alias` varchar(64) NOT NULL COMMENT '岗位标识',
  `content` varchar(255) DEFAULT NULL COMMENT '岗位描述',
  `sort` int(11) DEFAULT NULL COMMENT '排序',
  `status` tinyint(1) DEFAULT NULL COMMENT '岗位状态',
  `create_time` int(11) DEFAULT NULL COMMENT '创建时间',
  `delete_time` int(11) DEFAULT NULL COMMENT '软删除标识',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 ROW_FORMAT=DYNAMIC COMMENT='岗位管理';

-- ----------------------------
-- Records of sa_jobs
-- ----------------------------
BEGIN;
INSERT INTO `sa_jobs` (`id`, `title`, `alias`, `content`, `sort`, `status`, `create_time`, `delete_time`) VALUES (1, '董事长', 'ceo', '日常划水~', 1, 1, 1611234206, NULL);
INSERT INTO `sa_jobs` (`id`, `title`, `alias`, `content`, `sort`, `status`, `create_time`, `delete_time`) VALUES (2, '人力资源', 'hr', '招聘人员，员工考核，绩效奖励！', 2, 1, 1611234288, NULL);
INSERT INTO `sa_jobs` (`id`, `title`, `alias`, `content`, `sort`, `status`, `create_time`, `delete_time`) VALUES (3, '首席技术岗', 'cto', '主要职责是设计公司的未来，其更多的工作应该是前瞻性的，也就是制定下一代产品的策略和进行研究工作，属于技术战略的重要执行者。CTO还是高级市场人员，他可以从技术角度非常有效地帮助公司推广理念，其中包括公司对技术趋势所持的看法。因此，在大型用户会议上CTO会阐述产品下一代的走向和功能，这也是重要的市场策略。', 3, 1, 1611274959, NULL);
INSERT INTO `sa_jobs` (`id`, `title`, `alias`, `content`, `sort`, `status`, `create_time`, `delete_time`) VALUES (4, '首席运营官', 'coo', '又常称为运营官或营运总监)是公司团体里负责监督管理每日活动的高阶官员。COO是企业组织中最高层的成员之一，监测每日的公司运作，并直接报告给首席执行官。在某些公司中COO会同时兼任总裁，但通常COO还是以兼任常务或资深副总裁的情况居多。', 4, 1, 1611274981, NULL);
INSERT INTO `sa_jobs` (`id`, `title`, `alias`, `content`, `sort`, `status`, `create_time`, `delete_time`) VALUES (5, '首席财务官', 'cof', '企业治理结构发展到一个新阶段的必然产物。没有首席财务官的治理结构不是现代意义上完善的治理结构。从这一层面上看，中国构造治理结构也应设立CFO之类的职位。当然，从本质上讲，CFO在现代治理结构中的真正含义，不是其名称的改变、官位的授予，而是其职责权限的取得，在管理中作用的真正发挥。', 5, 1, 1611275010, NULL);
INSERT INTO `sa_jobs` (`id`, `title`, `alias`, `content`, `sort`, `status`, `create_time`, `delete_time`) VALUES (6, '普通员工', 'pop', '一线员工', 6, 1, 1611275128, NULL);
COMMIT;

-- ----------------------------
-- Table structure for sa_plugin
-- ----------------------------
DROP TABLE IF EXISTS `sa_plugin`;
CREATE TABLE `sa_plugin` (
  `id` int(11) unsigned NOT NULL AUTO_INCREMENT COMMENT '主键',
  `name` varchar(32) NOT NULL COMMENT '标识',
  `title` varchar(32) NOT NULL COMMENT '插件名称',
  `intro` varchar(255) NOT NULL COMMENT '插件简介',
  `icon` varchar(255) DEFAULT NULL COMMENT '插件图标',
  `author` varchar(32) NOT NULL COMMENT '插件作者',
  `home` varchar(255) DEFAULT NULL COMMENT '前台主页',
  `version` varchar(32) NOT NULL COMMENT '插件版本',
  `config` int(1) unsigned DEFAULT '0' COMMENT '是否配置',
  `menu` int(1) unsigned DEFAULT '1' COMMENT '后台菜单',
  `import` int(11) unsigned DEFAULT '0' COMMENT '导入时间戳',
  `status` int(1) unsigned DEFAULT '1' COMMENT '当前状态',
  `create_time` int(11) DEFAULT NULL COMMENT '创建时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 ROW_FORMAT=DYNAMIC COMMENT='插件开发助手';

-- ----------------------------
-- Records of sa_plugin
-- ----------------------------
BEGIN;
COMMIT;

-- ----------------------------
-- Table structure for sa_system_log
-- ----------------------------
DROP TABLE IF EXISTS `sa_system_log`;
CREATE TABLE `sa_system_log` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT COMMENT '主键',
  `name` varchar(32) DEFAULT NULL COMMENT '用户名/或系统',
  `module` varchar(16) DEFAULT NULL COMMENT '模块名',
  `controller` varchar(120) DEFAULT NULL COMMENT '控制器',
  `action` varchar(64) DEFAULT NULL COMMENT '方法名',
  `url` varchar(255) DEFAULT NULL COMMENT '访问地址',
  `file` varchar(255) DEFAULT NULL COMMENT '错误文件地址',
  `line` int(11) unsigned DEFAULT '0' COMMENT '错误代码行号',
  `code` varchar(12) DEFAULT NULL COMMENT '状态码',
  `error` varchar(255) DEFAULT NULL COMMENT '异常消息',
  `params` text COMMENT '请求参数',
  `ip` varchar(32) NOT NULL COMMENT 'IP地址',
  `method` varchar(16) DEFAULT NULL COMMENT '访问方式',
  `type` varchar(16) DEFAULT NULL COMMENT '日志类型',
  `status` int(11) DEFAULT '1' COMMENT '执行状态',
  `create_time` int(11) DEFAULT NULL COMMENT '创建时间',
  PRIMARY KEY (`id`) USING BTREE,
  KEY `type` (`type`) USING BTREE,
  KEY `module` (`module`) USING BTREE,
  KEY `action` (`action`) USING BTREE,
  KEY `ip` (`ip`) USING BTREE,
  KEY `method` (`method`) USING BTREE,
  KEY `create_time` (`create_time`) USING BTREE,
  KEY `line` (`line`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=67 DEFAULT CHARSET=utf8mb4 ROW_FORMAT=DYNAMIC COMMENT='系统日志表';

-- ----------------------------
-- Records of sa_system_log
-- ----------------------------
BEGIN;
INSERT INTO `sa_system_log` (`id`, `name`, `module`, `controller`, `action`, `url`, `file`, `line`, `code`, `error`, `params`, `ip`, `method`, `type`, `status`, `create_time`) VALUES (65, 'admin', 'index', 'app\\index\\controller\\Index', 'index', '//127.0.0.1:8787/index', 'D:\\Project\\swiftadmin\\app\\index\\controller\\Index.php', 29, '0', 'include(D:\\Project\\swiftadmin\\public123.php): Failed to open stream: No such file or directory', 'a:0:{}', '127.0.0.1', 'GET', '1', 1, 1688348865);
INSERT INTO `sa_system_log` (`id`, `name`, `module`, `controller`, `action`, `url`, `file`, `line`, `code`, `error`, `params`, `ip`, `method`, `type`, `status`, `create_time`) VALUES (66, 'admin', 'admin', 'app\\admin\\controller\\system\\Admin', 'center', '//127.0.0.1:8787/admin/system/Admin/center', '/Users/cluo/code/php/study/swiftadmin/vendor/topthink/think-orm/src/model/concern/Attribute.php', 240, '0', 'Array to string conversion', 'a:0:{}', '127.0.0.1', 'GET', '1', 1, 1743089043);
COMMIT;

-- ----------------------------
-- Table structure for sa_user
-- ----------------------------
DROP TABLE IF EXISTS `sa_user`;
CREATE TABLE `sa_user` (
  `id` mediumint(8) unsigned NOT NULL AUTO_INCREMENT COMMENT '主键',
  `group_id` smallint(5) unsigned NOT NULL DEFAULT '1' COMMENT '组id',
  `nickname` varchar(32) DEFAULT NULL COMMENT '用户昵称',
  `pwd` varchar(64) DEFAULT NULL COMMENT '密码',
  `salt` varchar(32) DEFAULT NULL COMMENT '密码盐',
  `qq` varchar(20) DEFAULT NULL COMMENT 'QQ',
  `wechat` varchar(64) DEFAULT NULL COMMENT '微信号',
  `avatar` varchar(200) DEFAULT '' COMMENT '头像',
  `heart` varchar(64) DEFAULT '这个人很懒，什么都没有留下～ ' COMMENT '用户心情',
  `email` varchar(50) DEFAULT NULL COMMENT '邮箱地址',
  `mobile` bigint(20) DEFAULT NULL COMMENT '手机号',
  `name` varchar(64) DEFAULT NULL COMMENT '真实姓名',
  `prove` int(1) unsigned DEFAULT '0' COMMENT '实名认证',
  `prove_time` datetime DEFAULT NULL COMMENT '认证时间',
  `idcard` varchar(20) DEFAULT NULL COMMENT '身份证号',
  `address` varchar(255) DEFAULT NULL COMMENT '家庭住址',
  `zipcode` varchar(32) DEFAULT NULL COMMENT '邮政编码',
  `modify_name` int(10) unsigned DEFAULT '0' COMMENT '修改次数',
  `score` mediumint(9) unsigned DEFAULT '0' COMMENT '积分',
  `money` decimal(10,2) unsigned DEFAULT '0.00' COMMENT '钱包',
  `question` varchar(50) DEFAULT NULL COMMENT '密保问题',
  `answer` varchar(50) DEFAULT NULL COMMENT '答案',
  `gender` int(1) unsigned DEFAULT '1' COMMENT '性别',
  `status` tinyint(1) NOT NULL DEFAULT '1' COMMENT '状态',
  `app_id` int(11) DEFAULT NULL COMMENT '用户appid',
  `app_secret` varchar(32) DEFAULT NULL COMMENT '用户appsecret',
  `hits` mediumint(8) unsigned DEFAULT NULL COMMENT '点击量',
  `hits_day` mediumint(8) unsigned DEFAULT NULL COMMENT '日点击',
  `hits_week` mediumint(8) unsigned DEFAULT NULL COMMENT '周点击',
  `hits_month` mediumint(8) unsigned DEFAULT NULL COMMENT '月点击',
  `hits_lasttime` int(11) DEFAULT NULL COMMENT '点击时间',
  `valicode` varchar(32) DEFAULT NULL COMMENT '激活码',
  `invite_id` int(11) unsigned DEFAULT '0' COMMENT '邀请人',
  `login_ip` varchar(32) DEFAULT NULL COMMENT '登录ip',
  `login_time` int(11) DEFAULT NULL COMMENT '登录时间',
  `login_count` smallint(6) DEFAULT '1' COMMENT '登录次数',
  `url` varchar(1) DEFAULT NULL COMMENT '用户地址',
  `create_ip` varchar(32) DEFAULT NULL COMMENT '注册IP',
  `create_time` int(11) NOT NULL COMMENT '注册时间',
  `delete_time` int(11) DEFAULT NULL COMMENT '软删除标识',
  PRIMARY KEY (`id`) USING BTREE,
  KEY `id` (`id`) USING BTREE,
  KEY `group_id` (`group_id`,`status`) USING BTREE,
  KEY `create_time` (`create_time`) USING BTREE,
  KEY `login_time` (`login_time`) USING BTREE,
  KEY `invite_id` (`invite_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 ROW_FORMAT=DYNAMIC COMMENT='会员管理';

-- ----------------------------
-- Records of sa_user
-- ----------------------------
BEGIN;
INSERT INTO `sa_user` (`id`, `group_id`, `nickname`, `pwd`, `salt`, `qq`, `wechat`, `avatar`, `heart`, `email`, `mobile`, `name`, `prove`, `prove_time`, `idcard`, `address`, `zipcode`, `modify_name`, `score`, `money`, `question`, `answer`, `gender`, `status`, `app_id`, `app_secret`, `hits`, `hits_day`, `hits_week`, `hits_month`, `hits_lasttime`, `valicode`, `invite_id`, `login_ip`, `login_time`, `login_count`, `url`, `create_ip`, `create_time`, `delete_time`) VALUES (1, 1, '创始人', '513bd12b00b512d0b879962b777b5560', 'wdONQC', NULL, NULL, '/upload/avatars/a0b923820dcc509a_100x100.png', '这个人很懒，什么都没有留下～ ', 'test@swiftadmin.net', NULL, '林自图', 0, '2022-11-04 20:04:55', '15253325632533', '河北省邯郸市中华区人民东路023号', '', 0, 100, 1983.56, '你的幸运数字是？', '1', 1, 1, 10001, 'myKDalrGjpEVxWPQcXzwFu', NULL, NULL, NULL, NULL, NULL, NULL, 1, '127.0.0.1', 1686621464, 163, NULL, '1861775580', 1657332918, NULL);
COMMIT;

-- ----------------------------
-- Table structure for sa_user_group
-- ----------------------------
DROP TABLE IF EXISTS `sa_user_group`;
CREATE TABLE `sa_user_group` (
  `id` mediumint(8) unsigned NOT NULL AUTO_INCREMENT COMMENT '主键',
  `title` char(100) NOT NULL DEFAULT '' COMMENT '会员组名',
  `alias` varchar(32) DEFAULT NULL COMMENT '会员标识',
  `score` int(11) DEFAULT NULL COMMENT '会员组积分',
  `pay` int(1) unsigned DEFAULT '0' COMMENT '是否可购买',
  `price` decimal(10,2) unsigned DEFAULT '0.00' COMMENT '购买价格',
  `upgrade` int(1) DEFAULT NULL COMMENT '是否自动升级',
  `status` tinyint(1) NOT NULL DEFAULT '1' COMMENT '会员组状态',
  `content` varchar(255) DEFAULT NULL COMMENT '会员组说明',
  `expire_time` int(11) unsigned DEFAULT '0' COMMENT '组过期时间',
  `create_time` int(11) DEFAULT NULL COMMENT '创建时间',
  `delete_time` int(11) DEFAULT NULL COMMENT '软删除标识',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 ROW_FORMAT=DYNAMIC COMMENT='会员组管理';

-- ----------------------------
-- Records of sa_user_group
-- ----------------------------
BEGIN;
INSERT INTO `sa_user_group` (`id`, `title`, `alias`, `score`, `pay`, `price`, `upgrade`, `status`, `content`, `expire_time`, `create_time`, `delete_time`) VALUES (1, '初级会员', 'v1', 10, 0, 0.00, 1, 1, '新注册会员', 0, 1649039829, NULL);
INSERT INTO `sa_user_group` (`id`, `title`, `alias`, `score`, `pay`, `price`, `upgrade`, `status`, `content`, `expire_time`, `create_time`, `delete_time`) VALUES (2, '中级会员', 'v2', 100, 0, 0.00, 1, 1, '活跃会员', 0, 1649039829, NULL);
INSERT INTO `sa_user_group` (`id`, `title`, `alias`, `score`, `pay`, `price`, `upgrade`, `status`, `content`, `expire_time`, `create_time`, `delete_time`) VALUES (3, '高级会员', 'VIP', 500, 1, 0.00, 1, 1, '高级会员', 0, 1649039829, NULL);
INSERT INTO `sa_user_group` (`id`, `title`, `alias`, `score`, `pay`, `price`, `upgrade`, `status`, `content`, `expire_time`, `create_time`, `delete_time`) VALUES (4, '超级会员', 'SVIP', 2000, 1, 0.00, 1, 1, '超神会员', 0, 1649039829, NULL);
COMMIT;

-- ----------------------------
-- Table structure for sa_user_log
-- ----------------------------
DROP TABLE IF EXISTS `sa_user_log`;
CREATE TABLE `sa_user_log` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '访问ID',
  `nickname` varchar(60) COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '用户帐号',
  `login_id` int(11) DEFAULT NULL COMMENT '用户ID',
  `login_ip` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '用户IP',
  `login_agent` varchar(512) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '浏览器 UA',
  `login_os` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '操作系统',
  `login_browser` varchar(120) COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '浏览器',
  `status` int(1) DEFAULT '0' COMMENT '登录状态',
  `error` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '错误信息',
  `create_time` int(11) DEFAULT NULL COMMENT '登录时间',
  PRIMARY KEY (`id`) USING BTREE,
  KEY `user_ip` (`login_ip`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC COMMENT='用户记录表';

-- ----------------------------
-- Records of sa_user_log
-- ----------------------------
BEGIN;
COMMIT;

-- ----------------------------
-- Table structure for sa_user_notice
-- ----------------------------
DROP TABLE IF EXISTS `sa_user_notice`;
CREATE TABLE `sa_user_notice` (
  `id` int(11) unsigned NOT NULL AUTO_INCREMENT COMMENT '主键',
  `type` enum('系统','会员') DEFAULT '系统' COMMENT '消息类型',
  `user_id` int(11) NOT NULL COMMENT '用户ID',
  `title` varchar(255) DEFAULT NULL COMMENT '消息标题',
  `content` text NOT NULL COMMENT '消息内容',
  `send_id` int(11) unsigned DEFAULT '0' COMMENT '发送者ID',
  `send_ip` varchar(64) DEFAULT '10.10.11.22' COMMENT '发送者IP地址',
  `is_system` int(1) unsigned NOT NULL DEFAULT '1' COMMENT '系统消息',
  `push` int(1) unsigned DEFAULT '0' COMMENT '推送状态',
  `status` int(1) unsigned DEFAULT '0' COMMENT '消息状态',
  `create_time` int(11) DEFAULT NULL COMMENT '创建时间',
  `delete_time` int(11) DEFAULT NULL COMMENT '软删除标识',
  PRIMARY KEY (`id`) USING BTREE,
  KEY `id` (`id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 ROW_FORMAT=DYNAMIC COMMENT='工单数据表';

-- ----------------------------
-- Records of sa_user_notice
-- ----------------------------
BEGIN;
INSERT INTO `sa_user_notice` (`id`, `type`, `user_id`, `title`, `content`, `send_id`, `send_ip`, `is_system`, `push`, `status`, `create_time`, `delete_time`) VALUES (1, '系统', 1, '一条消息', '这里是消息内容哦', 0, '10.10.11.22', 1, 0, 0, 1611275010, NULL);
COMMIT;

-- ----------------------------
-- Table structure for sa_user_third
-- ----------------------------
DROP TABLE IF EXISTS `sa_user_third`;
CREATE TABLE `sa_user_third` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT COMMENT 'ID',
  `user_id` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '会员ID',
  `type` varchar(30) DEFAULT '' COMMENT '登录类型',
  `apptype` varchar(50) DEFAULT '' COMMENT '应用类型',
  `unionid` varchar(100) DEFAULT '' COMMENT '第三方UNIONID',
  `openid` varchar(100) DEFAULT '' COMMENT '第三方OPENID',
  `nickname` varchar(100) DEFAULT '' COMMENT '第三方会员昵称',
  `access_token` varchar(120) DEFAULT '' COMMENT 'AccessToken',
  `refresh_token` varchar(120) DEFAULT NULL,
  `expires_in` int(10) unsigned DEFAULT '0' COMMENT '有效期',
  `create_time` int(10) unsigned DEFAULT NULL COMMENT '创建时间',
  `update_time` int(10) unsigned DEFAULT NULL COMMENT '更新时间',
  `logintime` int(10) unsigned DEFAULT NULL COMMENT '登录时间',
  `expiretime` int(10) unsigned DEFAULT NULL COMMENT '过期时间',
  PRIMARY KEY (`id`,`user_id`) USING BTREE,
  KEY `user_id` (`user_id`,`type`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 ROW_FORMAT=DYNAMIC COMMENT='第三方登录表';

-- ----------------------------
-- Records of sa_user_third
-- ----------------------------
BEGIN;
COMMIT;

-- ----------------------------
-- Table structure for sa_user_validate
-- ----------------------------
DROP TABLE IF EXISTS `sa_user_validate`;
CREATE TABLE `sa_user_validate` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT COMMENT '主键',
  `email` varchar(64) DEFAULT NULL COMMENT '邮箱',
  `mobile` varchar(16) DEFAULT NULL COMMENT '手机号',
  `code` varchar(255) DEFAULT NULL COMMENT '验证码',
  `event` varchar(32) DEFAULT NULL COMMENT '事务类型',
  `status` int(11) DEFAULT '0' COMMENT '验证码状态',
  `create_time` int(11) DEFAULT NULL COMMENT '创建时间',
  `delete_time` int(11) DEFAULT NULL COMMENT '软删除标识',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 ROW_FORMAT=DYNAMIC COMMENT='用户验证码表';

-- ----------------------------
-- Records of sa_user_validate
-- ----------------------------
BEGIN;
COMMIT;

SET FOREIGN_KEY_CHECKS = 1;
