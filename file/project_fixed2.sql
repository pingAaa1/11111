CREATE DATABASE IF NOT EXISTS project_db DEFAULT CHARACTER SET utf8mb4;
USE `project_db`;
DROP TABLE IF EXISTS `slides`;
CREATE TABLE `slides` (
  `slides_id` int(10) unsigned NOT NULL AUTO_INCREMENT COMMENT '轮播图ID',
  `title` varchar(64) CHARACTER SET utf8 DEFAULT NULL COMMENT '标题',
  `content` varchar(255) CHARACTER SET utf8 DEFAULT NULL COMMENT '内容',
  `url` varchar(255) CHARACTER SET utf8 DEFAULT NULL COMMENT '链接',
  `img` varchar(255) CHARACTER SET utf8 DEFAULT NULL COMMENT '轮播图',
  `hits` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '点击量',
  `create_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`slides_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 ROW_FORMAT=DYNAMIC COMMENT='轮播图';

DROP TABLE IF EXISTS `auth`;
CREATE TABLE `auth` (
  `auth_id` int(10) unsigned NOT NULL AUTO_INCREMENT COMMENT '权限ID',
  `user_group` varchar(64) CHARACTER SET utf8 DEFAULT NULL COMMENT '用户组',
  `mod_name` varchar(64) CHARACTER SET utf8 DEFAULT NULL COMMENT '模块名',
  `table_name` varchar(64) CHARACTER SET utf8 DEFAULT NULL COMMENT '表名',
  `page_title` varchar(255) CHARACTER SET utf8 DEFAULT NULL COMMENT '页面标题',
  `path` varchar(255) CHARACTER SET utf8 DEFAULT NULL COMMENT '路由路径',
  `parent` varchar(64) CHARACTER SET utf8 DEFAULT NULL COMMENT '父级菜单',
  `parent_sort` int(10) NOT NULL DEFAULT '0' COMMENT '父级菜单排序',
  `position` varchar(32) CHARACTER SET utf8 DEFAULT NULL COMMENT '位置',
  `mode` varchar(32) CHARACTER SET utf8 NOT NULL DEFAULT '_blank' COMMENT '跳转方式',
  `add` tinyint(1) unsigned NOT NULL DEFAULT '1' COMMENT '是否可增加',
  `del` tinyint(1) unsigned NOT NULL DEFAULT '1' COMMENT '是否可删除',
  `set` tinyint(1) unsigned NOT NULL DEFAULT '1' COMMENT '是否可修改',
  `get` tinyint(1) unsigned NOT NULL DEFAULT '1' COMMENT '是否可查看',
  `field_add` text CHARACTER SET utf8 COMMENT '添加字段',
  `field_set` text CHARACTER SET utf8 COMMENT '修改字段',
  `field_get` text CHARACTER SET utf8 COMMENT '查询字段',
  `table_nav_name` varchar(500) CHARACTER SET utf8 DEFAULT NULL COMMENT '跨表导航名称',
  `table_nav` varchar(500) CHARACTER SET utf8 DEFAULT NULL COMMENT '跨表导航',
  `option` text CHARACTER SET utf8 COMMENT '配置',
  `create_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`auth_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 ROW_FORMAT=DYNAMIC COMMENT='用户权限管理';

DROP TABLE IF EXISTS `upload`;
CREATE TABLE `upload` (
  `upload_id` int(11) NOT NULL AUTO_INCREMENT COMMENT '上传ID',
  `name` varchar(64) CHARACTER SET utf8 DEFAULT NULL COMMENT '文件名',
  `path` varchar(255) CHARACTER SET utf8 DEFAULT NULL COMMENT '访问路径',
  `file` varchar(255) CHARACTER SET utf8 DEFAULT NULL COMMENT '文件路径',
  `display` varchar(255) CHARACTER SET utf8 DEFAULT NULL COMMENT '显示顺序',
  `father_id` int(11) DEFAULT '0' COMMENT '父级ID',
  `dir` varchar(255) CHARACTER SET utf8 DEFAULT NULL COMMENT '文件夹',
  `type` varchar(32) CHARACTER SET utf8 DEFAULT NULL COMMENT '文件类型',
  PRIMARY KEY (`upload_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 ROW_FORMAT=DYNAMIC COMMENT='文件上传';
insert into `upload` values ('1','movie.mp4','/upload/movie.mp4','',null,'0',null,'video');
DROP TABLE IF EXISTS `user_group`;
CREATE TABLE `user_group` (
  `group_id` mediumint(8) unsigned NOT NULL AUTO_INCREMENT COMMENT '用户组ID',
  `display` smallint(4) unsigned NOT NULL DEFAULT '100' COMMENT '显示顺序',
  `name` varchar(16) CHARACTER SET utf8 NOT NULL DEFAULT '' COMMENT '名称',
  `description` varchar(255) CHARACTER SET utf8 DEFAULT NULL COMMENT '描述',
  `source_table` varchar(255) CHARACTER SET utf8 DEFAULT NULL COMMENT '来源表',
  `source_field` varchar(255) CHARACTER SET utf8 DEFAULT NULL COMMENT '来源字段',
  `source_id` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '来源ID',
  `register` smallint(1) unsigned DEFAULT '0' COMMENT '注册位置',
  `create_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`group_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 ROW_FORMAT=DYNAMIC COMMENT='用户组';
DROP TABLE IF EXISTS `article`;
CREATE TABLE `article` (
  `article_id` mediumint(8) unsigned NOT NULL AUTO_INCREMENT COMMENT '文章id',
  `title` varchar(125) NOT NULL DEFAULT '' COMMENT '标题',
  `type` varchar(64) NOT NULL DEFAULT '0' COMMENT '文章分类',
  `hits` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '点击数',
  `praise_len` int(11) NOT NULL DEFAULT '0' COMMENT '点赞数',
  `create_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `source` varchar(255) DEFAULT NULL COMMENT '来源',
  `url` varchar(255) DEFAULT NULL COMMENT '来源地址',
  `tag` varchar(255) DEFAULT NULL COMMENT '标签',
  `content` longtext COMMENT '正文',
  `img` varchar(255) DEFAULT NULL COMMENT '封面图',
  `description` text COMMENT '文章描述',
  PRIMARY KEY (`article_id`,`title`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 ROW_FORMAT=DYNAMIC COMMENT='文章';
DROP TABLE IF EXISTS `access_token`;
CREATE TABLE `access_token` (
  `token_id` int(11) unsigned NOT NULL AUTO_INCREMENT COMMENT '临时访问牌ID',
  `token` varchar(64) CHARACTER SET utf8 DEFAULT NULL COMMENT '临时访问牌',
  `info` text CHARACTER SET utf8 COMMENT '信息',
  `maxage` int(2) NOT NULL DEFAULT '2' COMMENT '最大寿命：默认2小时',
  `create_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `user_id` int(11) unsigned NOT NULL DEFAULT '0' COMMENT '用户编号',
  PRIMARY KEY (`token_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 ROW_FORMAT=DYNAMIC COMMENT='登陆访问时长';
insert into `access_token` values ('57','5accf85cb6a7f06f0aa2968deadaec1b',null,'2','2025-04-30 18:21:49.0','2025-04-30 18:21:49.0','1');
insert into `access_token` values ('58','46ff1d4d07714f046ba07b34bffe0af9',null,'2','2025-04-30 18:21:49.0','2025-04-30 18:21:49.0','1');
insert into `access_token` values ('59','ed9d6cba9826fda1beafcd9326be7a86',null,'2','2025-04-30 18:21:49.0','2025-04-30 18:21:49.0','1');
insert into `access_token` values ('60','c99763c1833ea0785d9e2b81da3fd28f',null,'2','2025-04-30 18:21:49.0','2025-04-30 18:21:49.0','1');
insert into `access_token` values ('61','33fbfaccd6d1cb9143e4129bd919d4b0',null,'2','2025-04-30 18:21:49.0','2025-04-30 18:21:49.0','1');
insert into `access_token` values ('62','493e13da5f293ba67a56a0fe3e1fa6cf',null,'2','2025-04-30 18:21:49.0','2025-04-30 18:21:49.0','1');
insert into `access_token` values ('63','c4b48e9e2160db09c703041a8fee0a1f',null,'2','2025-04-30 18:21:49.0','2025-04-30 18:21:49.0','1');
insert into `access_token` values ('64','d13cdaefd3823c360c959a02a262f71d',null,'2','2025-04-30 18:21:49.0','2025-04-30 18:21:49.0','1');
insert into `access_token` values ('65','6c6ff426fd77ea5a2025ce5ed2e42c8a',null,'2','2025-04-30 18:21:49.0','2025-04-30 18:21:49.0','1');
insert into `access_token` values ('66','80930065a61ffcdd5cbb75f60932973c',null,'2','2025-04-30 18:21:49.0','2025-04-30 18:21:49.0','1');
insert into `access_token` values ('67','94114763cf2e3b020495d8a27096d4ef',null,'2','2025-04-30 18:21:49.0','2025-04-30 18:21:49.0','1');
insert into `access_token` values ('68','761052c551c97c9317bc3aa475c85b84',null,'2','2025-04-30 18:21:49.0','2025-04-30 18:21:49.0','1');
insert into `access_token` values ('69','7c44ef14131a0ba7c16aa16cef104065',null,'2','2025-04-30 18:21:49.0','2025-04-30 18:21:49.0','1');
insert into `access_token` values ('70','96380f3d9542c80d04bdade1cf7635a5',null,'2','2025-04-30 18:21:49.0','2025-04-30 18:21:49.0','1');
insert into `access_token` values ('71','bfdc7acfcbf5763fda81945b60961222',null,'2','2025-04-30 18:21:49.0','2025-04-30 18:21:49.0','1');
insert into `access_token` values ('72','170a598e51ae8ae2badde20a42fe171d',null,'2','2025-04-30 18:21:49.0','2025-04-30 18:21:49.0','1');
insert into `access_token` values ('73','c82c357488c75926a92d8a9608d4b367',null,'2','2025-04-30 18:21:49.0','2025-04-30 18:21:49.0','1');
insert into `access_token` values ('74','4d35290c023f407a820f37dbbb1ceb09',null,'2','2025-04-30 18:21:49.0','2025-04-30 18:21:49.0','1');
insert into `access_token` values ('75','8d19162776682b695c0f62f3c7a92fec',null,'2','2025-04-30 18:21:49.0','2025-04-30 18:21:49.0','1');
insert into `access_token` values ('76','a7ea2cdc9a2be179e19200e593ad5a69',null,'2','2025-04-30 18:21:49.0','2025-04-30 18:21:49.0','1');
insert into `access_token` values ('77','c79a554f9832adc01f19682c5d576bc4',null,'2','2025-04-30 18:21:49.0','2025-04-30 18:21:49.0','1');
insert into `access_token` values ('78','1c7d95001fa09951a679841c8100ad1f',null,'2','2025-04-30 18:21:49.0','2025-04-30 18:21:49.0','1');
insert into `access_token` values ('79','776da1bcdd01ddb3cbf0a37fa13fc5b0',null,'2','2025-04-30 18:21:49.0','2025-04-30 18:21:49.0','1');
insert into `access_token` values ('80','d336e88e57c329d0166931292c1fac41',null,'2','2025-04-30 18:21:49.0','2025-04-30 18:21:49.0','1');
insert into `access_token` values ('81','37a40f526a6c82fc6110b512802d35bf',null,'2','2025-04-30 18:21:49.0','2025-04-30 18:21:49.0','1');
insert into `access_token` values ('82','691ad331771f4109206d58aeee572371',null,'2','2025-04-30 18:21:49.0','2025-04-30 18:21:49.0','1');
insert into `access_token` values ('83','9942e458886219960d3344b4a6a6fbec',null,'2','2025-04-30 18:21:49.0','2025-04-30 18:21:49.0','1');
insert into `access_token` values ('84','e9939a8b7ccf9f548f0bbb5664981f96',null,'2','2025-04-30 18:21:49.0','2025-04-30 18:21:49.0','1');
insert into `access_token` values ('85','f5b27912060d1909bef61fab9d96faae',null,'2','2025-04-30 18:21:49.0','2025-04-30 18:21:49.0','1');
insert into `access_token` values ('86','7c5888682f1d449eb1b62f0054a79fbf',null,'2','2025-04-30 18:21:49.0','2025-04-30 18:21:49.0','1');
insert into `access_token` values ('87','00dfdc6ac21c4a9da80fd71c990764d1',null,'2','2025-04-30 18:21:49.0','2025-04-30 18:21:49.0','1');
insert into `access_token` values ('88','3cce592bc72840ab932ce96d85a194da',null,'2','2025-04-30 18:21:49.0','2025-04-30 18:21:49.0','1');
insert into `access_token` values ('89','43fdaa989a644ad683ef4b4d488e8629',null,'2','2025-04-30 18:21:49.0','2025-04-30 18:21:49.0','1');
insert into `access_token` values ('90','d6a3cecadacff0dbd6b43b25372cc2a2',null,'2','2025-04-30 18:21:49.0','2025-04-30 18:21:49.0','1');
insert into `access_token` values ('91','5570bc5b07b3589f4ef8553bd46eb0d1',null,'2','2025-04-30 18:21:49.0','2025-04-30 18:21:49.0','1');
insert into `access_token` values ('92','5570bc5b07b3589f4ef8553bd46eb0d1',null,'2','2025-04-30 18:21:49.0','2025-04-30 18:21:49.0','1');
insert into `access_token` values ('93','26c553bd2ee2ab6605d18dfd310d85f9',null,'2','2025-04-30 18:21:49.0','2025-04-30 18:21:49.0','1');
insert into `access_token` values ('94','3fd52f81236ed2c37ff91a6696d4e47a',null,'2','2025-04-30 18:21:49.0','2025-04-30 18:21:49.0','1');
insert into `access_token` values ('95','893332e9ee67d60d8312b3700c58a359',null,'2','2025-04-30 18:21:49.0','2025-04-30 18:21:49.0','1');
insert into `access_token` values ('96','b7844068ade535b2e517df4a40948703',null,'2','2025-04-30 18:21:49.0','2025-04-30 18:21:49.0','1');
insert into `access_token` values ('97','179b37a5e1893c3af6b946bd5a1c8625',null,'2','2025-04-30 18:21:49.0','2025-04-30 18:21:49.0','1');
insert into `access_token` values ('98','3a47b8a040a83ebbc9194cb255dc668c',null,'2','2025-04-30 18:21:49.0','2025-04-30 18:21:49.0','1');
insert into `access_token` values ('99','afa60196afb77dcc2b520ed13a817560',null,'2','2025-04-30 18:21:49.0','2025-04-30 18:21:49.0','1');
insert into `access_token` values ('100','7fc6d9b324f8c0a3a1784d04ef132692',null,'2','2025-04-30 18:21:49.0','2025-04-30 18:21:49.0','1');
insert into `access_token` values ('101','84e31b291f2bde6b7ceb27af5fe8eee3',null,'2','2025-04-30 18:21:49.0','2025-04-30 18:21:49.0','1');
DROP TABLE IF EXISTS `code_token`;
CREATE TABLE `code_token` (
  `code_token_id` int(11) NOT NULL AUTO_INCREMENT COMMENT '验证码ID',
  `token` varchar(255) CHARACTER SET latin1 DEFAULT NULL COMMENT '令牌',
  `code` varchar(255) CHARACTER SET latin1 DEFAULT NULL COMMENT '验证码',
  `expire_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '失效时间',
  `create_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`code_token_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 ROW_FORMAT=COMPACT COMMENT='验证码';
DROP TABLE IF EXISTS `collect`;
CREATE TABLE `collect` (
  `collect_id` int(10) unsigned NOT NULL AUTO_INCREMENT COMMENT '收藏ID',
  `user_id` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '收藏人ID',
  `source_table` varchar(255) CHARACTER SET utf8 DEFAULT NULL COMMENT '来源表',
  `source_field` varchar(255) CHARACTER SET utf8 DEFAULT NULL COMMENT '来源字段',
  `source_id` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '来源ID',
  `title` varchar(255) CHARACTER SET utf8 DEFAULT NULL COMMENT '标题',
  `img` varchar(255) CHARACTER SET utf8 DEFAULT NULL COMMENT '封面',
  `create_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`collect_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 ROW_FORMAT=DYNAMIC COMMENT='收藏';
DROP TABLE IF EXISTS `notice`;
CREATE TABLE `notice` (
  `notice_id` mediumint(8) unsigned NOT NULL AUTO_INCREMENT COMMENT '公告ID',
  `title` varchar(125) CHARACTER SET utf8 NOT NULL DEFAULT '' COMMENT '标题',
  `content` longtext CHARACTER SET utf8 COMMENT '正文',
  `create_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`notice_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 ROW_FORMAT=DYNAMIC COMMENT='公告';
insert into `notice` values ('1','网站公告','<p>公告，是指政府、团体对重大事件当众正式公布或者公开宣告，宣布。国务院2012年4月16日发布、2012年7月1日起施行的《党政机关公文处理工作条例》，对公告的使用表述为：“适用于向国内外宣布重要事项或者法定事项”。其中包含两方面的内容：一是向国内外宣布重要事项，公布依据政策、法令采取的重大行动等；二是向国内外宣布法定事项，公布依据法律规定告知国内外的有关重要规定和重大行动等。</p>','2025-04-30 18:21:49.0','2025-04-30 18:21:49.0');
insert into `notice` values ('2','关于我们','<p>       一个网站要取得成功，要有先进的理念、先进的思想，更为重要的是抢占先机，及时行动。网络世界可谓一日千里、 日新月异，一个网站只有把握先机，抓住机遇，才</p><p>可能有更多的机会获得成功，可能处于网络行业发展的致高点，可能创建出成功的网站，才能能获得成功。要知道一种网站新模式在网络上只有保持几天的优势,因为人们很容易“COPY" 和模仿，因此，唯有不</p><p>断创新，不失时机地推出新的服务、新的模式、新的思想，网站才可能长久立于不败之地。</p>','2025-04-30 18:21:49.0','2025-04-30 18:21:49.0');
insert into `notice` values ('3','联系方式','<h3>网站内容及品牌合作</h3><p>Email：xxxx@qq.com</p><h3>商务合作</h3><p>电话：010-xxxxxxx</p><p>Email：xxxx@qq.com</p><h3><br></h3><h3><br></h3><p><br></p>','2025-04-30 18:21:49.0','2025-04-30 18:21:49.0');
insert into `notice` values ('4','网站介绍','<p>此处可上传文字、图片、视频、超链接、表格等内容区</p>','2025-04-30 18:21:49.0','2025-04-30 18:21:49.0');
DROP TABLE IF EXISTS `article_type`;
CREATE TABLE `article_type` (
  `type_id` smallint(5) unsigned NOT NULL AUTO_INCREMENT COMMENT '分类ID',
  `display` smallint(4) unsigned NOT NULL DEFAULT '100' COMMENT '显示顺序',
  `name` varchar(16) NOT NULL DEFAULT '' COMMENT '分类名称',
  `father_id` smallint(5) unsigned NOT NULL DEFAULT '0' COMMENT '上级分类ID',
  `description` varchar(255) DEFAULT NULL COMMENT '描述',
  `icon` text COMMENT '分类图标',
  `url` varchar(255) DEFAULT NULL COMMENT '外链地址',
  `create_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`type_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 ROW_FORMAT=DYNAMIC COMMENT='文章分类';
DROP TABLE IF EXISTS `praise`;
CREATE TABLE `praise` (
  `praise_id` int(10) unsigned NOT NULL AUTO_INCREMENT COMMENT '点赞ID',
  `user_id` int(11) unsigned NOT NULL DEFAULT '0' COMMENT '点赞人',
  `create_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `source_table` varchar(255) CHARACTER SET utf8 DEFAULT NULL COMMENT '来源表',
  `source_field` varchar(255) CHARACTER SET utf8 DEFAULT NULL COMMENT '来源字段',
  `source_id` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '来源ID',
  `status` tinyint(1) NOT NULL DEFAULT '1' COMMENT '点赞状态:1为点赞，0已取消',
  PRIMARY KEY (`praise_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 ROW_FORMAT=DYNAMIC COMMENT='点赞';
DROP TABLE IF EXISTS `hits`;
CREATE TABLE `hits` (
  `hits_id` int(10) unsigned NOT NULL AUTO_INCREMENT COMMENT '点赞ID',
  `user_id` int(11) unsigned NOT NULL DEFAULT '0' COMMENT '点赞人',
  `create_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `source_table` varchar(255) CHARACTER SET utf8 DEFAULT NULL COMMENT '来源表',
  `source_field` varchar(255) CHARACTER SET utf8 DEFAULT NULL COMMENT '来源字段',
  `source_id` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '来源ID',
  PRIMARY KEY (`hits_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 ROW_FORMAT=DYNAMIC COMMENT='用户点击';
DROP TABLE IF EXISTS `comment`;
CREATE TABLE `comment` (
  `comment_id` int(11) unsigned NOT NULL AUTO_INCREMENT COMMENT '评论ID',
  `user_id` int(11) unsigned NOT NULL DEFAULT '0' COMMENT '评论人ID',
  `reply_to_id` int(11) unsigned NOT NULL DEFAULT '0' COMMENT '回复评论ID',
  `content` longtext CHARACTER SET utf8 COMMENT '内容',
  `nickname` varchar(255) CHARACTER SET utf8 DEFAULT NULL COMMENT '昵称',
  `avatar` varchar(255) CHARACTER SET utf8 DEFAULT NULL COMMENT '头像地址',
  `create_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `source_table` varchar(255) CHARACTER SET utf8 DEFAULT NULL COMMENT '来源表',
  `source_field` varchar(255) CHARACTER SET utf8 DEFAULT NULL COMMENT '来源字段',
  `source_id` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '来源ID',
  PRIMARY KEY (`comment_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 ROW_FORMAT=DYNAMIC COMMENT='评论';
DROP TABLE IF EXISTS `user`;
CREATE TABLE `user` (
  `user_id` int(8) unsigned NOT NULL AUTO_INCREMENT COMMENT '用户ID',
  `state` smallint(1) unsigned NOT NULL DEFAULT '1' COMMENT '账户状态：(1可用|2异常|3已冻结|4已注销)',
  `user_group` varchar(32) CHARACTER SET utf8 DEFAULT NULL COMMENT '所在用户组',
  `login_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '上次登录时间',
  `phone` varchar(11) CHARACTER SET utf8 DEFAULT NULL COMMENT '手机号码',
  `phone_state` smallint(1) unsigned NOT NULL DEFAULT '0' COMMENT '手机认证：(0未认证|1审核中|2已认证)',
  `username` varchar(16) CHARACTER SET utf8 NOT NULL DEFAULT '' COMMENT '用户名',
  `nickname` varchar(16) CHARACTER SET utf8 DEFAULT '' COMMENT '昵称',
  `password` varchar(64) CHARACTER SET utf8 NOT NULL DEFAULT '' COMMENT '密码',
  `email` varchar(64) CHARACTER SET utf8 DEFAULT '' COMMENT '邮箱',
  `email_state` smallint(1) unsigned NOT NULL DEFAULT '0' COMMENT '邮箱认证：(0未认证|1审核中|2已认证)',
  `avatar` varchar(255) CHARACTER SET utf8 DEFAULT NULL COMMENT '头像地址',
  `open_id` varchar(255) CHARACTER SET utf8 DEFAULT NULL COMMENT '针对获取用户信息字段',
  `create_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `vip_level` varchar(255) CHARACTER SET utf8 DEFAULT NULL COMMENT '会员等级',
  `vip_discount` double(10,2) DEFAULT '0.00' COMMENT '会员折扣',
  `integral` int(11) DEFAULT '0' COMMENT '积分',
  `balance` double(10,2) DEFAULT '0.00' COMMENT '余额',
  PRIMARY KEY (`user_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 ROW_FORMAT=DYNAMIC COMMENT='用户账户';
insert into `user` values ('1','1','管理员','2025-04-06 17:25:22.0',null,'0','admin','admin','bfd59291e825b5f2bbf1eb76569f8fe7','','0','/api/upload/admin_avatar.jpg',null,'2025-04-30 17:35:13.0',null,'0.0','0','0.0');
ALTER TABLE `user` DROP COLUMN balance;
ALTER TABLE `user` DROP COLUMN integral;
ALTER TABLE `user` DROP COLUMN vip_level;
ALTER TABLE `user` DROP COLUMN vip_discount;
UPDATE `user` SET password = 'asd123';
UPDATE user SET avatar = '/api/upload/admin_avatar.jpg';
DROP TABLE IF EXISTS `owner_user`;
CREATE TABLE `owner_user`(owner_user_id int(11) NOT NULL AUTO_INCREMENT COMMENT '业主用户ID',
`user_name` varchar(64) comment '用户姓名',
`user_age` double(8,2) DEFAULT 0 comment '用户年龄',
`user_gender` varchar(64) comment '用户性别',
`examine_state` varchar(16) DEFAULT '未审核' NOT NULL comment '审核状态',
`user_id` int(11) DEFAULT '0' NOT NULL comment '用户ID',
`create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
`update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
PRIMARY KEY (owner_user_id))ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 comment '业主用户';
insert into `owner_user` values (1,'用户姓名1',1,'用户性别1','已通过',2,'2025-04-10 22:58:57','2025-04-10 22:58:57');
insert into user(user_group,username,nickname,password,avatar) values ('业主用户','yonghu1','yonghu1','asd123','/api/upload/default_avatar.jpg');
insert into `owner_user` values (2,'用户姓名2',2,'用户性别2','已通过',3,'2025-04-10 22:58:57','2025-04-10 22:58:57');
insert into user(user_group,username,nickname,password,avatar) values ('业主用户','yonghu2','yonghu2','asd123','/api/upload/default_avatar.jpg');
insert into `owner_user` values (3,'用户姓名3',3,'用户性别3','已通过',4,'2025-04-10 22:58:57','2025-04-10 22:58:57');
insert into user(user_group,username,nickname,password,avatar) values ('业主用户','yonghu3','yonghu3','asd123','/api/upload/default_avatar.jpg');

DROP TABLE IF EXISTS `tenant_user`;
CREATE TABLE `tenant_user`(tenant_user_id int(11) NOT NULL AUTO_INCREMENT COMMENT '租客用户ID',
`tenant_name` varchar(64) comment '租客姓名',
`tenant_age` double(8,2) DEFAULT 0 comment '租客年龄',
`tenant_gender` varchar(64) comment '租客性别',
`examine_state` varchar(16) DEFAULT '未审核' NOT NULL comment '审核状态',
`user_id` int(11) DEFAULT '0' NOT NULL comment '用户ID',
`create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
`update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
PRIMARY KEY (tenant_user_id))ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 comment '租客用户';
insert into `tenant_user` values (1,'租客姓名1',1,'租客性别1','已通过',5,'2025-04-10 22:58:57','2025-04-10 22:58:57');
insert into user(user_group,username,nickname,password,avatar) values ('租客用户','yonghu4','yonghu4','asd123','/api/upload/default_avatar.jpg');
insert into `tenant_user` values (2,'租客姓名2',2,'租客性别2','已通过',6,'2025-04-10 22:58:57','2025-04-10 22:58:57');
insert into user(user_group,username,nickname,password,avatar) values ('租客用户','yonghu5','yonghu5','asd123','/api/upload/default_avatar.jpg');
insert into `tenant_user` values (3,'租客姓名3',3,'租客性别3','已通过',7,'2025-04-10 22:58:57','2025-04-10 22:58:57');
insert into user(user_group,username,nickname,password,avatar) values ('租客用户','yonghu6','yonghu6','asd123','/api/upload/default_avatar.jpg');

DROP TABLE IF EXISTS `property_users`;
CREATE TABLE `property_users`(property_users_id int(11) NOT NULL AUTO_INCREMENT COMMENT '物业用户ID',
`property_name` varchar(64) comment '物业姓名',
`property_age` double(8,2) DEFAULT 0 comment '物业年龄',
`property_gender` varchar(64) comment '物业性别',
`examine_state` varchar(16) DEFAULT '未审核' NOT NULL comment '审核状态',
`user_id` int(11) DEFAULT '0' NOT NULL comment '用户ID',
`create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
`update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
PRIMARY KEY (property_users_id))ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 comment '物业用户';
insert into `property_users` values (1,'物业姓名1',1,'物业性别1','已通过',8,'2025-04-10 22:58:57','2025-04-10 22:58:57');
insert into user(user_group,username,nickname,password,avatar) values ('物业用户','yonghu7','yonghu7','asd123','/api/upload/default_avatar.jpg');
insert into `property_users` values (2,'物业姓名2',2,'物业性别2','已通过',9,'2025-04-10 22:58:57','2025-04-10 22:58:57');
insert into user(user_group,username,nickname,password,avatar) values ('物业用户','yonghu8','yonghu8','asd123','/api/upload/default_avatar.jpg');
insert into `property_users` values (3,'物业姓名3',3,'物业性别3','已通过',10,'2025-04-10 22:58:57','2025-04-10 22:58:57');
insert into user(user_group,username,nickname,password,avatar) values ('物业用户','yonghu9','yonghu9','asd123','/api/upload/default_avatar.jpg');

DROP TABLE IF EXISTS `housing_information`;
CREATE TABLE `housing_information`(housing_information_id int(11) NOT NULL AUTO_INCREMENT COMMENT '房屋信息ID',
`property_users` int(11) DEFAULT 0 comment '物业用户',
`owner_user` int(11) DEFAULT 0 comment '业主用户',
`tenant_user` int(11) DEFAULT 0 comment '租客用户',
`house_number` varchar(64) comment '房屋号码',
`type_of_house` varchar(64) comment '房屋类型',
`location_of_house` varchar(64) comment '房屋位置',
`details_introduction` text comment '详情简介',
`owner_repair_limit_times` int(8) DEFAULT 0 NOT NULL comment '报修限制次数',
`tenant_repair_limit_times` int(8) DEFAULT 0 NOT NULL comment '报修限制次数',
`owner_complaints_limit_times` int(8) DEFAULT 0 NOT NULL comment '投诉限制次数',
`tenant_complaints_limit_times` int(8) DEFAULT 0 NOT NULL comment '投诉限制次数',
`property_costs_limit_times` int(8) DEFAULT 0 NOT NULL comment '发送费用限制次数',
`create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
`update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
PRIMARY KEY (housing_information_id))ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 comment '房屋信息';
insert into `housing_information` values (1,0,0,0,'房屋号码1','房屋类型1','房屋位置1','详情简介1',0,0,0,0,0,'2025-04-10 22:58:57','2025-04-10 22:58:57');
insert into `housing_information` values (2,0,0,0,'房屋号码2','房屋类型2','房屋位置2','详情简介2',0,0,0,0,0,'2025-04-10 22:58:57','2025-04-10 22:58:57');
insert into `housing_information` values (3,0,0,0,'房屋号码3','房屋类型3','房屋位置3','详情简介3',0,0,0,0,0,'2025-04-10 22:58:57','2025-04-10 22:58:57');
insert into `housing_information` values (4,0,0,0,'房屋号码4','房屋类型4','房屋位置4','详情简介4',0,0,0,0,0,'2025-04-10 22:58:57','2025-04-10 22:58:57');
insert into `housing_information` values (5,0,0,0,'房屋号码5','房屋类型5','房屋位置5','详情简介5',0,0,0,0,0,'2025-04-10 22:58:57','2025-04-10 22:58:57');
insert into `housing_information` values (6,0,0,0,'房屋号码6','房屋类型6','房屋位置6','详情简介6',0,0,0,0,0,'2025-04-10 22:58:57','2025-04-10 22:58:57');
insert into `housing_information` values (7,0,0,0,'房屋号码7','房屋类型7','房屋位置7','详情简介7',0,0,0,0,0,'2025-04-10 22:58:57','2025-04-10 22:58:57');
insert into `housing_information` values (8,0,0,0,'房屋号码8','房屋类型8','房屋位置8','详情简介8',0,0,0,0,0,'2025-04-10 22:58:57','2025-04-10 22:58:57');
insert into `housing_information` values (9,0,0,0,'房屋号码9','房屋类型9','房屋位置9','详情简介9',0,0,0,0,0,'2025-04-10 22:58:57','2025-04-10 22:58:57');
insert into `housing_information` values (10,0,0,0,'房屋号码10','房屋类型10','房屋位置10','详情简介10',0,0,0,0,0,'2025-04-10 22:58:57','2025-04-10 22:58:57');
insert into `housing_information` values (11,0,0,0,'房屋号码11','房屋类型11','房屋位置11','详情简介11',0,0,0,0,0,'2025-04-10 22:58:57','2025-04-10 22:58:57');
insert into `housing_information` values (12,0,0,0,'房屋号码12','房屋类型12','房屋位置12','详情简介12',0,0,0,0,0,'2025-04-10 22:58:57','2025-04-10 22:58:57');

DROP TABLE IF EXISTS `type_of_house`;
CREATE TABLE `type_of_house`(type_of_house_id int(11) NOT NULL AUTO_INCREMENT COMMENT '房屋类型ID',
`type_of_house` varchar(64) comment '房屋类型',
`create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
`update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
PRIMARY KEY (type_of_house_id))ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 comment '房屋类型';
insert into `type_of_house` values (1,'房屋类型1','2025-04-10 22:58:57','2025-04-10 22:58:57');
insert into `type_of_house` values (2,'房屋类型2','2025-04-10 22:58:57','2025-04-10 22:58:57');
insert into `type_of_house` values (3,'房屋类型3','2025-04-10 22:58:57','2025-04-10 22:58:57');
insert into `type_of_house` values (4,'房屋类型4','2025-04-10 22:58:57','2025-04-10 22:58:57');
insert into `type_of_house` values (5,'房屋类型5','2025-04-10 22:58:57','2025-04-10 22:58:57');
insert into `type_of_house` values (6,'房屋类型6','2025-04-10 22:58:57','2025-04-10 22:58:57');
insert into `type_of_house` values (7,'房屋类型7','2025-04-10 22:58:57','2025-04-10 22:58:57');
insert into `type_of_house` values (8,'房屋类型8','2025-04-10 22:58:57','2025-04-10 22:58:57');
insert into `type_of_house` values (9,'房屋类型9','2025-04-10 22:58:57','2025-04-10 22:58:57');
insert into `type_of_house` values (10,'房屋类型10','2025-04-10 22:58:57','2025-04-10 22:58:57');
insert into `type_of_house` values (11,'房屋类型11','2025-04-10 22:58:57','2025-04-10 22:58:57');
insert into `type_of_house` values (12,'房屋类型12','2025-04-10 22:58:57','2025-04-10 22:58:57');

DROP TABLE IF EXISTS `owner_repair`;
CREATE TABLE `owner_repair`(owner_repair_id int(11) NOT NULL AUTO_INCREMENT COMMENT '业主报修ID',
`property_users` int(11) DEFAULT 0 comment '物业用户',
`owner_user` int(11) DEFAULT 0 comment '业主用户',
`house_number` varchar(64) comment '房屋号码',
`type_of_house` varchar(64) comment '房屋类型',
`location_of_house` varchar(64) comment '房屋位置',
`repair_time` datetime comment '报修时间',
`remarks_for_repair` text comment '报修备注',
`repair_status` varchar(64) comment '报修状态',
`examine_state` varchar(16) DEFAULT '未审核' NOT NULL comment '审核状态',
`examine_reply` varchar(255) DEFAULT '' comment '审核回复',
`create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
`update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
PRIMARY KEY (owner_repair_id))ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 comment '业主报修';
insert into `owner_repair` values (1,0,0,'房屋号码1','房屋类型1','房屋位置1','2025-04-10 22:58:57','报修备注1','报修状态1','已通过','','2025-04-10 22:58:57','2025-04-10 22:58:57');
insert into `owner_repair` values (2,0,0,'房屋号码2','房屋类型2','房屋位置2','2025-04-10 22:58:57','报修备注2','报修状态2','已通过','','2025-04-10 22:58:57','2025-04-10 22:58:57');
insert into `owner_repair` values (3,0,0,'房屋号码3','房屋类型3','房屋位置3','2025-04-10 22:58:57','报修备注3','报修状态3','已通过','','2025-04-10 22:58:57','2025-04-10 22:58:57');
insert into `owner_repair` values (4,0,0,'房屋号码4','房屋类型4','房屋位置4','2025-04-10 22:58:57','报修备注4','报修状态4','已通过','','2025-04-10 22:58:57','2025-04-10 22:58:57');
insert into `owner_repair` values (5,0,0,'房屋号码5','房屋类型5','房屋位置5','2025-04-10 22:58:57','报修备注5','报修状态5','已通过','','2025-04-10 22:58:57','2025-04-10 22:58:57');
insert into `owner_repair` values (6,0,0,'房屋号码6','房屋类型6','房屋位置6','2025-04-10 22:58:57','报修备注6','报修状态6','已通过','','2025-04-10 22:58:57','2025-04-10 22:58:57');
insert into `owner_repair` values (7,0,0,'房屋号码7','房屋类型7','房屋位置7','2025-04-10 22:58:57','报修备注7','报修状态7','已通过','','2025-04-10 22:58:57','2025-04-10 22:58:57');
insert into `owner_repair` values (8,0,0,'房屋号码8','房屋类型8','房屋位置8','2025-04-10 22:58:57','报修备注8','报修状态8','已通过','','2025-04-10 22:58:57','2025-04-10 22:58:57');
insert into `owner_repair` values (9,0,0,'房屋号码9','房屋类型9','房屋位置9','2025-04-10 22:58:57','报修备注9','报修状态9','已通过','','2025-04-10 22:58:57','2025-04-10 22:58:57');
insert into `owner_repair` values (10,0,0,'房屋号码10','房屋类型10','房屋位置10','2025-04-10 22:58:57','报修备注10','报修状态10','已通过','','2025-04-10 22:58:57','2025-04-10 22:58:57');
insert into `owner_repair` values (11,0,0,'房屋号码11','房屋类型11','房屋位置11','2025-04-10 22:58:57','报修备注11','报修状态11','已通过','','2025-04-10 22:58:57','2025-04-10 22:58:57');
insert into `owner_repair` values (12,0,0,'房屋号码12','房屋类型12','房屋位置12','2025-04-10 22:58:57','报修备注12','报修状态12','已通过','','2025-04-10 22:58:57','2025-04-10 22:58:57');

DROP TABLE IF EXISTS `tenant_repair`;
CREATE TABLE `tenant_repair`(tenant_repair_id int(11) NOT NULL AUTO_INCREMENT COMMENT '租客报修ID',
`property_users` int(11) DEFAULT 0 comment '物业用户',
`tenant_user` int(11) DEFAULT 0 comment '租客用户',
`house_number` varchar(64) comment '房屋号码',
`type_of_house` varchar(64) comment '房屋类型',
`location_of_house` varchar(64) comment '房屋位置',
`repair_time` datetime comment '报修时间',
`remarks_for_repair` text comment '报修备注',
`repair_status` varchar(64) comment '报修状态',
`examine_state` varchar(16) DEFAULT '未审核' NOT NULL comment '审核状态',
`examine_reply` varchar(255) DEFAULT '' comment '审核回复',
`create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
`update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
PRIMARY KEY (tenant_repair_id))ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 comment '租客报修';
insert into `tenant_repair` values (1,0,0,'房屋号码1','房屋类型1','房屋位置1','2025-04-10 22:58:57','报修备注1','报修状态1','已通过','','2025-04-10 22:58:57','2025-04-10 22:58:57');
insert into `tenant_repair` values (2,0,0,'房屋号码2','房屋类型2','房屋位置2','2025-04-10 22:58:57','报修备注2','报修状态2','已通过','','2025-04-10 22:58:57','2025-04-10 22:58:57');
insert into `tenant_repair` values (3,0,0,'房屋号码3','房屋类型3','房屋位置3','2025-04-10 22:58:57','报修备注3','报修状态3','已通过','','2025-04-10 22:58:57','2025-04-10 22:58:57');
insert into `tenant_repair` values (4,0,0,'房屋号码4','房屋类型4','房屋位置4','2025-04-10 22:58:57','报修备注4','报修状态4','已通过','','2025-04-10 22:58:57','2025-04-10 22:58:57');
insert into `tenant_repair` values (5,0,0,'房屋号码5','房屋类型5','房屋位置5','2025-04-10 22:58:57','报修备注5','报修状态5','已通过','','2025-04-10 22:58:57','2025-04-10 22:58:57');
insert into `tenant_repair` values (6,0,0,'房屋号码6','房屋类型6','房屋位置6','2025-04-10 22:58:57','报修备注6','报修状态6','已通过','','2025-04-10 22:58:57','2025-04-10 22:58:57');
insert into `tenant_repair` values (7,0,0,'房屋号码7','房屋类型7','房屋位置7','2025-04-10 22:58:57','报修备注7','报修状态7','已通过','','2025-04-10 22:58:57','2025-04-10 22:58:57');
insert into `tenant_repair` values (8,0,0,'房屋号码8','房屋类型8','房屋位置8','2025-04-10 22:58:57','报修备注8','报修状态8','已通过','','2025-04-10 22:58:57','2025-04-10 22:58:57');
insert into `tenant_repair` values (9,0,0,'房屋号码9','房屋类型9','房屋位置9','2025-04-10 22:58:57','报修备注9','报修状态9','已通过','','2025-04-10 22:58:57','2025-04-10 22:58:57');
insert into `tenant_repair` values (10,0,0,'房屋号码10','房屋类型10','房屋位置10','2025-04-10 22:58:57','报修备注10','报修状态10','已通过','','2025-04-10 22:58:57','2025-04-10 22:58:57');
insert into `tenant_repair` values (11,0,0,'房屋号码11','房屋类型11','房屋位置11','2025-04-10 22:58:57','报修备注11','报修状态11','已通过','','2025-04-10 22:58:57','2025-04-10 22:58:57');
insert into `tenant_repair` values (12,0,0,'房屋号码12','房屋类型12','房屋位置12','2025-04-10 22:58:57','报修备注12','报修状态12','已通过','','2025-04-10 22:58:57','2025-04-10 22:58:57');

DROP TABLE IF EXISTS `owner_complaints`;
CREATE TABLE `owner_complaints`(owner_complaints_id int(11) NOT NULL AUTO_INCREMENT COMMENT '业主投诉ID',
`property_users` int(11) DEFAULT 0 comment '物业用户',
`owner_user` int(11) DEFAULT 0 comment '业主用户',
`house_number` varchar(64) comment '房屋号码',
`type_of_house` varchar(64) comment '房屋类型',
`location_of_house` varchar(64) comment '房屋位置',
`feedback_time` datetime comment '反馈时间',
`type_of_feedback` varchar(64) comment '反馈类型',
`feedback_content` text comment '反馈内容',
`processing_progress` varchar(64) comment '处理进度',
`examine_state` varchar(16) DEFAULT '未审核' NOT NULL comment '审核状态',
`examine_reply` varchar(255) DEFAULT '' comment '审核回复',
`create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
`update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
PRIMARY KEY (owner_complaints_id))ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 comment '业主投诉';
insert into `owner_complaints` values (1,0,0,'房屋号码1','房屋类型1','房屋位置1','2025-04-10 22:58:57','反馈类型1','反馈内容1','处理进度1','已通过','','2025-04-10 22:58:57','2025-04-10 22:58:57');
insert into `owner_complaints` values (2,0,0,'房屋号码2','房屋类型2','房屋位置2','2025-04-10 22:58:57','反馈类型2','反馈内容2','处理进度2','已通过','','2025-04-10 22:58:57','2025-04-10 22:58:57');
insert into `owner_complaints` values (3,0,0,'房屋号码3','房屋类型3','房屋位置3','2025-04-10 22:58:57','反馈类型3','反馈内容3','处理进度3','已通过','','2025-04-10 22:58:57','2025-04-10 22:58:57');
insert into `owner_complaints` values (4,0,0,'房屋号码4','房屋类型4','房屋位置4','2025-04-10 22:58:57','反馈类型4','反馈内容4','处理进度4','已通过','','2025-04-10 22:58:57','2025-04-10 22:58:57');
insert into `owner_complaints` values (5,0,0,'房屋号码5','房屋类型5','房屋位置5','2025-04-10 22:58:57','反馈类型5','反馈内容5','处理进度5','已通过','','2025-04-10 22:58:57','2025-04-10 22:58:57');
insert into `owner_complaints` values (6,0,0,'房屋号码6','房屋类型6','房屋位置6','2025-04-10 22:58:57','反馈类型6','反馈内容6','处理进度6','已通过','','2025-04-10 22:58:57','2025-04-10 22:58:57');
insert into `owner_complaints` values (7,0,0,'房屋号码7','房屋类型7','房屋位置7','2025-04-10 22:58:57','反馈类型7','反馈内容7','处理进度7','已通过','','2025-04-10 22:58:57','2025-04-10 22:58:57');
insert into `owner_complaints` values (8,0,0,'房屋号码8','房屋类型8','房屋位置8','2025-04-10 22:58:57','反馈类型8','反馈内容8','处理进度8','已通过','','2025-04-10 22:58:57','2025-04-10 22:58:57');
insert into `owner_complaints` values (9,0,0,'房屋号码9','房屋类型9','房屋位置9','2025-04-10 22:58:57','反馈类型9','反馈内容9','处理进度9','已通过','','2025-04-10 22:58:57','2025-04-10 22:58:57');
insert into `owner_complaints` values (10,0,0,'房屋号码10','房屋类型10','房屋位置10','2025-04-10 22:58:57','反馈类型10','反馈内容10','处理进度10','已通过','','2025-04-10 22:58:57','2025-04-10 22:58:57');
insert into `owner_complaints` values (11,0,0,'房屋号码11','房屋类型11','房屋位置11','2025-04-10 22:58:57','反馈类型11','反馈内容11','处理进度11','已通过','','2025-04-10 22:58:57','2025-04-10 22:58:57');
insert into `owner_complaints` values (12,0,0,'房屋号码12','房屋类型12','房屋位置12','2025-04-10 22:58:57','反馈类型12','反馈内容12','处理进度12','已通过','','2025-04-10 22:58:57','2025-04-10 22:58:57');

DROP TABLE IF EXISTS `tenant_complaints`;
CREATE TABLE `tenant_complaints`(tenant_complaints_id int(11) NOT NULL AUTO_INCREMENT COMMENT '租客投诉ID',
`property_users` int(11) DEFAULT 0 comment '物业用户',
`tenant_user` int(11) DEFAULT 0 comment '租客用户',
`house_number` varchar(64) comment '房屋号码',
`type_of_house` varchar(64) comment '房屋类型',
`feedback_time` datetime comment '反馈时间',
`type_of_feedback` varchar(64) comment '反馈类型',
`feedback_content` text comment '反馈内容',
`processing_progress` varchar(64) comment '处理进度',
`examine_state` varchar(16) DEFAULT '未审核' NOT NULL comment '审核状态',
`examine_reply` varchar(255) DEFAULT '' comment '审核回复',
`create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
`update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
PRIMARY KEY (tenant_complaints_id))ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 comment '租客投诉';
insert into `tenant_complaints` values (1,0,0,'房屋号码1','房屋类型1','2025-04-10 22:58:57','反馈类型1','反馈内容1','处理进度1','已通过','','2025-04-10 22:58:57','2025-04-10 22:58:57');
insert into `tenant_complaints` values (2,0,0,'房屋号码2','房屋类型2','2025-04-10 22:58:57','反馈类型2','反馈内容2','处理进度2','已通过','','2025-04-10 22:58:57','2025-04-10 22:58:57');
insert into `tenant_complaints` values (3,0,0,'房屋号码3','房屋类型3','2025-04-10 22:58:57','反馈类型3','反馈内容3','处理进度3','已通过','','2025-04-10 22:58:57','2025-04-10 22:58:57');
insert into `tenant_complaints` values (4,0,0,'房屋号码4','房屋类型4','2025-04-10 22:58:57','反馈类型4','反馈内容4','处理进度4','已通过','','2025-04-10 22:58:57','2025-04-10 22:58:57');
insert into `tenant_complaints` values (5,0,0,'房屋号码5','房屋类型5','2025-04-10 22:58:57','反馈类型5','反馈内容5','处理进度5','已通过','','2025-04-10 22:58:57','2025-04-10 22:58:57');
insert into `tenant_complaints` values (6,0,0,'房屋号码6','房屋类型6','2025-04-10 22:58:57','反馈类型6','反馈内容6','处理进度6','已通过','','2025-04-10 22:58:57','2025-04-10 22:58:57');
insert into `tenant_complaints` values (7,0,0,'房屋号码7','房屋类型7','2025-04-10 22:58:57','反馈类型7','反馈内容7','处理进度7','已通过','','2025-04-10 22:58:57','2025-04-10 22:58:57');
insert into `tenant_complaints` values (8,0,0,'房屋号码8','房屋类型8','2025-04-10 22:58:57','反馈类型8','反馈内容8','处理进度8','已通过','','2025-04-10 22:58:57','2025-04-10 22:58:57');
insert into `tenant_complaints` values (9,0,0,'房屋号码9','房屋类型9','2025-04-10 22:58:57','反馈类型9','反馈内容9','处理进度9','已通过','','2025-04-10 22:58:57','2025-04-10 22:58:57');
insert into `tenant_complaints` values (10,0,0,'房屋号码10','房屋类型10','2025-04-10 22:58:57','反馈类型10','反馈内容10','处理进度10','已通过','','2025-04-10 22:58:57','2025-04-10 22:58:57');
insert into `tenant_complaints` values (11,0,0,'房屋号码11','房屋类型11','2025-04-10 22:58:57','反馈类型11','反馈内容11','处理进度11','已通过','','2025-04-10 22:58:57','2025-04-10 22:58:57');
insert into `tenant_complaints` values (12,0,0,'房屋号码12','房屋类型12','2025-04-10 22:58:57','反馈类型12','反馈内容12','处理进度12','已通过','','2025-04-10 22:58:57','2025-04-10 22:58:57');

DROP TABLE IF EXISTS `property_costs`;
CREATE TABLE `property_costs`(property_costs_id int(11) NOT NULL AUTO_INCREMENT COMMENT '物业费用ID',
`property_users` int(11) DEFAULT 0 comment '物业用户',
`owner_user` int(11) DEFAULT 0 comment '业主用户',
`house_number` varchar(64) comment '房屋号码',
`type_of_house` varchar(64) comment '房屋类型',
`location_of_house` varchar(64) comment '房屋位置',
`sending_time` datetime comment '发送时间',
`this_months_expenses` double(8,2) DEFAULT 0 comment '本月费用',
`fee_details` text comment '费用详情',
`pay_state` varchar(16) DEFAULT '未支付' NOT NULL comment '支付状态',
`pay_type` varchar(16) DEFAULT '' comment '支付类型: 微信、支付宝、网银',
`create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
`update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
PRIMARY KEY (property_costs_id))ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 comment '物业费用';
insert into `property_costs` values (1,0,0,'房屋号码1','房屋类型1','房屋位置1','2025-04-10 22:58:58',1,'费用详情1','未支付','支付宝','2025-04-10 22:58:58','2025-04-10 22:58:58');
insert into `property_costs` values (2,0,0,'房屋号码2','房屋类型2','房屋位置2','2025-04-10 22:58:58',2,'费用详情2','未支付','支付宝','2025-04-10 22:58:58','2025-04-10 22:58:58');
insert into `property_costs` values (3,0,0,'房屋号码3','房屋类型3','房屋位置3','2025-04-10 22:58:58',3,'费用详情3','未支付','支付宝','2025-04-10 22:58:58','2025-04-10 22:58:58');
insert into `property_costs` values (4,0,0,'房屋号码4','房屋类型4','房屋位置4','2025-04-10 22:58:58',4,'费用详情4','未支付','支付宝','2025-04-10 22:58:58','2025-04-10 22:58:58');
insert into `property_costs` values (5,0,0,'房屋号码5','房屋类型5','房屋位置5','2025-04-10 22:58:58',5,'费用详情5','未支付','支付宝','2025-04-10 22:58:58','2025-04-10 22:58:58');
insert into `property_costs` values (6,0,0,'房屋号码6','房屋类型6','房屋位置6','2025-04-10 22:58:58',6,'费用详情6','未支付','支付宝','2025-04-10 22:58:58','2025-04-10 22:58:58');
insert into `property_costs` values (7,0,0,'房屋号码7','房屋类型7','房屋位置7','2025-04-10 22:58:58',7,'费用详情7','未支付','支付宝','2025-04-10 22:58:58','2025-04-10 22:58:58');
insert into `property_costs` values (8,0,0,'房屋号码8','房屋类型8','房屋位置8','2025-04-10 22:58:58',8,'费用详情8','未支付','支付宝','2025-04-10 22:58:58','2025-04-10 22:58:58');
insert into `property_costs` values (9,0,0,'房屋号码9','房屋类型9','房屋位置9','2025-04-10 22:58:58',9,'费用详情9','未支付','支付宝','2025-04-10 22:58:58','2025-04-10 22:58:58');
insert into `property_costs` values (10,0,0,'房屋号码10','房屋类型10','房屋位置10','2025-04-10 22:58:58',10,'费用详情10','未支付','支付宝','2025-04-10 22:58:58','2025-04-10 22:58:58');
insert into `property_costs` values (11,0,0,'房屋号码11','房屋类型11','房屋位置11','2025-04-10 22:58:58',11,'费用详情11','未支付','支付宝','2025-04-10 22:58:58','2025-04-10 22:58:58');
insert into `property_costs` values (12,0,0,'房屋号码12','房屋类型12','房屋位置12','2025-04-10 22:58:58',12,'费用详情12','未支付','支付宝','2025-04-10 22:58:58','2025-04-10 22:58:58');

DROP TABLE IF EXISTS `community_activities`;
CREATE TABLE `community_activities`(community_activities_id int(11) NOT NULL AUTO_INCREMENT COMMENT '社区活动ID',
`event_name` varchar(64) comment '活动名称',
`activity_type` varchar(64) comment '活动类型',
`active_address` varchar(64) comment '活动地址',
`cover_image` varchar(255) comment '封面图片',
`start_time` datetime comment '开始时间',
`activity_details` longtext comment '活动详情',
`hits` int(11) DEFAULT 0 NOT NULL comment '点击数',
`praise_len` int(11) DEFAULT 0 NOT NULL comment '点赞数',
`collect_len` int(11) DEFAULT 0 NOT NULL comment '收藏数',
`comment_len` int(11) DEFAULT 0 NOT NULL comment '评论数',
`recommend` int(11) DEFAULT '0' NOT NULL comment '智能推荐',
`enrollment_information_limit_times` int(8) DEFAULT 0 NOT NULL comment '报名限制次数',
`create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
`update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
PRIMARY KEY (community_activities_id))ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 comment '社区活动';
insert into `community_activities` values (1,'活动名称1','活动类型1','活动地址1','/api/upload/1859766589411295232.jpg','2025-04-10 22:58:58','此处可上传文字、图片、视频、超链接等内容区1',786,95,119,0,0,0,'2025-04-10 22:58:58','2025-04-10 22:58:58');
insert into `community_activities` values (2,'活动名称2','活动类型2','活动地址2','/api/upload/1859766610223431680.jpg','2025-04-10 22:58:58','此处可上传文字、图片、视频、超链接等内容区2',676,392,730,0,0,0,'2025-04-10 22:58:58','2025-04-10 22:58:58');
insert into `community_activities` values (3,'活动名称3','活动类型3','活动地址3','/api/upload/1859766625582972929.jpg','2025-04-10 22:58:58','此处可上传文字、图片、视频、超链接等内容区3',149,766,713,0,0,0,'2025-04-10 22:58:58','2025-04-10 22:58:58');
insert into `community_activities` values (4,'活动名称4','活动类型4','活动地址4','/api/upload/1859766631274643457.jpg','2025-04-10 22:58:58','此处可上传文字、图片、视频、超链接等内容区4',753,119,31,0,0,0,'2025-04-10 22:58:58','2025-04-10 22:58:58');
insert into `community_activities` values (5,'活动名称5','活动类型5','活动地址5','/api/upload/1859766637423493121.jpg','2025-04-10 22:58:58','此处可上传文字、图片、视频、超链接等内容区5',335,89,148,0,0,0,'2025-04-10 22:58:58','2025-04-10 22:58:58');
insert into `community_activities` values (6,'活动名称6','活动类型6','活动地址6','/api/upload/1859766603348967424.jpg','2025-04-10 22:58:58','此处可上传文字、图片、视频、超链接等内容区6',123,380,658,0,0,0,'2025-04-10 22:58:58','2025-04-10 22:58:58');
insert into `community_activities` values (7,'活动名称7','活动类型7','活动地址7','/api/upload/1859766583165976576.jpg','2025-04-10 22:58:58','此处可上传文字、图片、视频、超链接等内容区7',133,7,170,0,0,0,'2025-04-10 22:58:58','2025-04-10 22:58:58');
insert into `community_activities` values (8,'活动名称8','活动类型8','活动地址8','/api/upload/1859766618293272576.jpg','2025-04-10 22:58:58','此处可上传文字、图片、视频、超链接等内容区8',926,719,928,0,0,0,'2025-04-10 22:58:58','2025-04-10 22:58:58');
insert into `community_activities` values (9,'活动名称9','活动类型9','活动地址9','/api/upload/1859766576857743361.jpg','2025-04-10 22:58:58','此处可上传文字、图片、视频、超链接等内容区9',566,112,415,0,0,0,'2025-04-10 22:58:58','2025-04-10 22:58:58');
insert into `community_activities` values (10,'活动名称10','活动类型10','活动地址10','/api/upload/1859766594230550528.jpg','2025-04-10 22:58:58','此处可上传文字、图片、视频、超链接等内容区10',848,965,831,0,0,0,'2025-04-10 22:58:58','2025-04-10 22:58:58');
insert into `community_activities` values (11,'活动名称11','活动类型11','活动地址11','/api/upload/1859766571388370945.jpg','2025-04-10 22:58:58','此处可上传文字、图片、视频、超链接等内容区11',744,832,16,0,0,0,'2025-04-10 22:58:58','2025-04-10 22:58:58');
insert into `community_activities` values (12,'活动名称12','活动类型12','活动地址12','/api/upload/1859766565398904832.jpg','2025-04-10 22:58:58','此处可上传文字、图片、视频、超链接等内容区12',592,984,321,0,0,0,'2025-04-10 22:58:58','2025-04-10 22:58:58');

DROP TABLE IF EXISTS `activity_type`;
CREATE TABLE `activity_type`(activity_type_id int(11) NOT NULL AUTO_INCREMENT COMMENT '活动类型ID',
`activity_type` varchar(64) comment '活动类型',
`create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
`update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
PRIMARY KEY (activity_type_id))ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 comment '活动类型';
insert into `activity_type` values (1,'活动类型1','2025-04-10 22:58:58','2025-04-10 22:58:58');
insert into `activity_type` values (2,'活动类型2','2025-04-10 22:58:58','2025-04-10 22:58:58');
insert into `activity_type` values (3,'活动类型3','2025-04-10 22:58:58','2025-04-10 22:58:58');
insert into `activity_type` values (4,'活动类型4','2025-04-10 22:58:58','2025-04-10 22:58:58');
insert into `activity_type` values (5,'活动类型5','2025-04-10 22:58:58','2025-04-10 22:58:58');
insert into `activity_type` values (6,'活动类型6','2025-04-10 22:58:58','2025-04-10 22:58:58');
insert into `activity_type` values (7,'活动类型7','2025-04-10 22:58:58','2025-04-10 22:58:58');
insert into `activity_type` values (8,'活动类型8','2025-04-10 22:58:58','2025-04-10 22:58:58');
insert into `activity_type` values (9,'活动类型9','2025-04-10 22:58:58','2025-04-10 22:58:58');
insert into `activity_type` values (10,'活动类型10','2025-04-10 22:58:58','2025-04-10 22:58:58');
insert into `activity_type` values (11,'活动类型11','2025-04-10 22:58:58','2025-04-10 22:58:58');
insert into `activity_type` values (12,'活动类型12','2025-04-10 22:58:58','2025-04-10 22:58:58');

DROP TABLE IF EXISTS `enrollment_information`;
CREATE TABLE `enrollment_information`(enrollment_information_id int(11) NOT NULL AUTO_INCREMENT COMMENT '报名信息ID',
`enrolled_user` int(11) DEFAULT 0 comment '报名用户',
`event_name` varchar(64) comment '活动名称',
`activity_type` varchar(64) comment '活动类型',
`registration_time` datetime comment '报名时间',
`number_of_enrolment` double(8,2) DEFAULT 0 comment '报名人数',
`registration_remarks` text comment '报名备注',
`examine_state` varchar(16) DEFAULT '未审核' NOT NULL comment '审核状态',
`examine_reply` varchar(255) DEFAULT '' comment '审核回复',
`create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
`update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
PRIMARY KEY (enrollment_information_id))ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 comment '报名信息';
insert into `enrollment_information` values (1,0,'活动名称1','活动类型1','2025-04-10 22:58:58',1,'报名备注1','已通过','','2025-04-10 22:58:58','2025-04-10 22:58:58');
insert into `enrollment_information` values (2,0,'活动名称2','活动类型2','2025-04-10 22:58:58',2,'报名备注2','已通过','','2025-04-10 22:58:58','2025-04-10 22:58:58');
insert into `enrollment_information` values (3,0,'活动名称3','活动类型3','2025-04-10 22:58:58',3,'报名备注3','已通过','','2025-04-10 22:58:58','2025-04-10 22:58:58');
insert into `enrollment_information` values (4,0,'活动名称4','活动类型4','2025-04-10 22:58:58',4,'报名备注4','已通过','','2025-04-10 22:58:58','2025-04-10 22:58:58');
insert into `enrollment_information` values (5,0,'活动名称5','活动类型5','2025-04-10 22:58:58',5,'报名备注5','已通过','','2025-04-10 22:58:58','2025-04-10 22:58:58');
insert into `enrollment_information` values (6,0,'活动名称6','活动类型6','2025-04-10 22:58:58',6,'报名备注6','已通过','','2025-04-10 22:58:58','2025-04-10 22:58:58');
insert into `enrollment_information` values (7,0,'活动名称7','活动类型7','2025-04-10 22:58:58',7,'报名备注7','已通过','','2025-04-10 22:58:58','2025-04-10 22:58:58');
insert into `enrollment_information` values (8,0,'活动名称8','活动类型8','2025-04-10 22:58:58',8,'报名备注8','已通过','','2025-04-10 22:58:58','2025-04-10 22:58:58');
insert into `enrollment_information` values (9,0,'活动名称9','活动类型9','2025-04-10 22:58:58',9,'报名备注9','已通过','','2025-04-10 22:58:58','2025-04-10 22:58:58');
insert into `enrollment_information` values (10,0,'活动名称10','活动类型10','2025-04-10 22:58:58',10,'报名备注10','已通过','','2025-04-10 22:58:58','2025-04-10 22:58:58');
insert into `enrollment_information` values (11,0,'活动名称11','活动类型11','2025-04-10 22:58:58',11,'报名备注11','已通过','','2025-04-10 22:58:58','2025-04-10 22:58:58');
insert into `enrollment_information` values (12,0,'活动名称12','活动类型12','2025-04-10 22:58:58',12,'报名备注12','已通过','','2025-04-10 22:58:58','2025-04-10 22:58:58');

ALTER TABLE `owner_complaints` ADD COLUMN source_table varchar(255) comment '来源表', ADD COLUMN source_id int(10) DEFAULT 0 comment '来源ID', ADD COLUMN source_user_id int(10) DEFAULT 0 comment '来源用户';
ALTER TABLE `tenant_repair` ADD COLUMN source_table varchar(255) comment '来源表', ADD COLUMN source_id int(10) DEFAULT 0 comment '来源ID', ADD COLUMN source_user_id int(10) DEFAULT 0 comment '来源用户';
ALTER TABLE `property_costs` ADD COLUMN source_table varchar(255) comment '来源表', ADD COLUMN source_id int(10) DEFAULT 0 comment '来源ID', ADD COLUMN source_user_id int(10) DEFAULT 0 comment '来源用户';
ALTER TABLE `enrollment_information` ADD COLUMN source_table varchar(255) comment '来源表', ADD COLUMN source_id int(10) DEFAULT 0 comment '来源ID', ADD COLUMN source_user_id int(10) DEFAULT 0 comment '来源用户';
ALTER TABLE `tenant_complaints` ADD COLUMN source_table varchar(255) comment '来源表', ADD COLUMN source_id int(10) DEFAULT 0 comment '来源ID', ADD COLUMN source_user_id int(10) DEFAULT 0 comment '来源用户';
ALTER TABLE `owner_repair` ADD COLUMN source_table varchar(255) comment '来源表', ADD COLUMN source_id int(10) DEFAULT 0 comment '来源ID', ADD COLUMN source_user_id int(10) DEFAULT 0 comment '来源用户';

insert into `user_group` values ('1','100','管理员',null,'','','0','0','2025-04-10 22:58:59.0','2025-04-10 22:58:59.0');
insert into `user_group` values ('2','100','游客',null,'','','0','0','2025-04-10 22:58:59.0','2025-04-10 22:58:59.0');
insert into `user_group` values ('3','100','业主用户',null,'owner_user','owner_user_id','0','3','2025-04-10 22:58:59.0','2025-04-10 22:58:59.0');
insert into `user_group` values ('4','100','租客用户',null,'tenant_user','tenant_user_id','0','3','2025-04-10 22:58:59.0','2025-04-10 22:58:59.0');
insert into `user_group` values ('5','100','物业用户',null,'property_users','property_users_id','0','0','2025-04-10 22:58:59.0','2025-04-10 22:58:59.0');
UPDATE `auth`
SET `option` = '{"examine":true}'
WHERE `user_group` = '管理员'
  AND (`table_name` IN ('owner_user','tenant_user','property_users')
       OR `path` IN ('/owner_user/table','/tenant_user/table','/property_users/table'))
  AND (`option` IS NULL OR `option` = '' OR `option` = '{}');
ALTER TABLE `comment` ADD FOREIGN KEY (`user_id`) REFERENCES `user` (`user_id`) ON DELETE CASCADE;
ALTER TABLE `collect` ADD FOREIGN KEY (`user_id`) REFERENCES `user` (`user_id`) ON DELETE CASCADE;
ALTER TABLE `praise` ADD FOREIGN KEY (`user_id`) REFERENCES `user` (`user_id`) ON DELETE CASCADE;
insert into `slides` values ('1','轮播图1','内容1','/article/details?article=1','/api/upload/1811297856544309248.jpg','607','2025-04-10 22:58:59.0','2025-04-10 22:58:59.0');
insert into `slides` values ('2','轮播图2','内容2','/article/details?article=2','/api/upload/1811297823593857025.jpg','858','2025-04-10 22:58:59.0','2025-04-10 22:58:59.0');
insert into `slides` values ('3','轮播图3','内容3','/article/details?article=3','/api/upload/1811297896675409921.jpg','662','2025-04-10 22:58:59.0','2025-04-10 22:58:59.0');
insert into `article` values ('1','物业撤离了，遗留的经营性收入一直未还，如今烦恼终于解开','物业','678','0','2025-04-10 22:58:59.0','2025-04-10 22:58:59.0',null,null,null,'<p>近日，杭州市上城区丁兰街道辰秀嘉园物业管理委员会工作人员来到街道办事处，将一面写着“心系群众、情系群众、热情贴心、敢于担当”的锦旗和一封感谢信，交到了街道物业综合服务中心工作人员手中。</p><p><br></p><p>字里行间，凝聚着小区居民的感谢。</p><p><br></p><p><br></p><p>自2021年10月，原物业公司撤离辰秀嘉园后，遗留下的经营性收入一直未归还，长期影响小区的正常运转，成为业主的心头之患。</p><p><br></p><p>小区第五届业主委员会与该物业公司多次协商未果，2023年新成立的物管委介入后，同样没有实质进展。</p><p><br></p><p>就在物管委与小区业主倍感无力之时，街道物业综合服务中心工作人员不仅积极组织协调，还邀请了上城区住建局物管科到现场指导，共同推动问题的解决。历经数轮协商，终于促使原物业公司归还了小区的经营性收入，并确保资金安全转入指定账户，彻底解决了这一久悬未决的难题，赢得小区居民一致好评。</p><p><br></p><p>在日常工作中，物业综合服务中心工作人员始终以居民需求为先，无论是紧急报修还是各类投诉，他们总能迅速响应，高效调度资源，逐一击破难题。尤其对于新成立的业委会与物管委，更是提供全方位指导，从法律法规解读到实际操作培训，再到矛盾化解与服务质量提升，为社区自治组织的成长奠定了坚实基础。</p><p><br></p><p>目前，丁兰街道物业综合服务中心已成功协助37个小区顺利完成业委会换届选举，促成22个物管委的成立，极大提升了社区治理效能，促进了自治与共治的深度融合。</p>','/api/upload/1811318125073793025.jpg',null);
insert into `article` values ('2','成功直选新物业 让“三无”小区迎“新生”','物业','984','0','2025-04-10 22:59:00.0','2025-04-10 22:59:00.0',null,null,null,'<p>高新区清池街道浞源社区盛海第一园小区通过“业主直选”模式迎来新物业入驻，结束了自2020年以来长达4年无物业管理、无主管部门、无人防物防的“三无”小区状态。截至目前，清池街道采用“业主直选”模式，累计为4个安置小区、3个社会小区选聘高质量专业化物业企业，各小区物业服务水平不断提高。</p><p><br></p><p>“此前，小区没有物业实在是不方便，管理也不到位，看别的小区都有专业的物业公司，真是羡慕。”小区居民杨继宇说。盛海第一园小区自2020年起原物业退出后，有长达4年的时间没有专业物业管理，只能实行“社区代管+居民自治”模式，由社区安排专人负责小区水电费代收代缴工作，落后的配套设施和粗放式管理早已不能满足居民的生活需求，小区管理模式的转变刻不容缓。</p><p><br></p><p><br></p><p>浞源社区工作人员同业主代表征求居民意见。</p><p><br></p><p>今年以来，清池街道以开展“物业管理提升攻坚年”为契机，召开党工委会议专题研究盛海第一园小区物业引入工作。街道在浞源社区组建攻坚专班，确定通过“业主直选”模式，引入专业的物业公司进行市场化管理，彻底解决小区历史遗留问题。</p><p><br></p><p>为推进物业引入工作，社区多次召开居民代表会和业主大会，围绕“物业服务内容及收费标准”“拟选聘物业服务企业的信用情况和管理实绩要求”“物业服务合同期限”等事项达成一致意见；浞源社区党委书记杨明带领工作人员利用工作日晚上、周末时间，就是否同意物业入驻、是否授权社区居民委员会组织选聘活动并签订物业服务合同等事项逐一征求居民意见。</p><p><br></p><p><br></p><p>浞源社区多次召开居民代表会议征求居民意见。</p><p><br></p><p>“我们非常希望能够有专业、负责的物业来管理我们的小区，为我们小区带来专业化的管理。”小区居民李良田说。经过5天物业企业报名和3天的公示，7月5日下午，社区居民委员会与浞心源物业管理有限公司签订物业服务合同，新物业正式入驻小区，盛海第一园小区“迎来新生”。</p><p><br></p><p>“进驻盛海第一园，我们会对整个小区的配套设施进行完善和优化，为小区居民提供更优质的物业服务。首先做好电梯维保和安装电梯无线对讲机，安装门禁监控、车棚和充电桩，同时配齐安保人员，修缮破损路面、解决杂物堆积等问题，让居民住得舒心、安心。”潍坊浞心源物业管理有限公司刘经理说。</p>','/api/upload/1811319772663513088.jpg',null);
insert into `article` values ('3','物业合同到期仍被管理近10年？当地街道办：积极推动业委会成立决定物业公司去留','物业','230','0','2025-04-10 22:59:00.0','2025-04-10 22:59:00.0',null,null,null,'<p>近日，广州市黄埔区悦涛雅苑小区业主王小姐（化名）与多位业主向羊城晚报《Y-记者帮》栏目反映，该小区与物业管理公司的合同在2015年已到期，但至今，该物业公司在未续约的情况下仍继续管理着小区，小区相关服务未能落实到位，业主与物业公司的矛盾也愈演愈烈。</p><p><br></p><p>当地街道办事处相关负责人回应，目前，悦涛雅苑小区物业委员会已组建完成，正积极推动业主委员会成立，业委会成立后，将由全体业主决定物业公司去留。</p><p>业主反映：物业公司少作为，安全隐患引担忧</p><p>悦涛雅苑小区位于黄埔街道丰乐南路南端，楼下是裕丰围地铁站，南边临港、东边有整治后的河涌，交通、绿化环境都较好。“本应是各方面都很不错的小区，却因为物业管理不到位，始终无法提高生活品质。”王小姐说，“前段时间雨水不断，未进行及时清理的地面长出了多处青苔，导致一些业主滑倒摔伤；小区内部的架空层常常停满了电动自行车，存在消防隐患；小区一侧的产业园未经业主同意私开了侧门，外来人员随意进出，封闭管理小区似乎变成了开放小区。”</p><p><br></p><p>王小姐表示，2000年起，广州市悦涛雅苑物业管理有限公司签约进驻，开始进行小区管理，合同早在多年前已到期，再也没有续约，但该公司仍一直充当着物业管理的角色。“小区业主的日常诉求总是无法得到响应。由于服务欠佳，不少业主拒缴物业费，也使得业主争取利益的主动权不足。”</p><p>物业公司：无维修基金，曾起诉业主追回物业费</p><p>带着业主反映的问题，记者走访了悦涛雅苑小区物业管理处，广州市悦涛雅苑物业管理有限公司相关负责人陈先生对业主提出的问题回应称：“1999年小区房屋销售时，由于行情不好，便没有收取物业维修基金，以至于如今小区的维修费用十分紧张。目前，为了把架空层的电动车挪出小区，已经新修建了单车棚，7月8日起就会配合居委会动员居民将电动自行车驶出小区；此外，若业主对产业园侧门进出小区提出疑虑，我们会与园区方协商关闭。”</p><p><br></p><p><br></p><p>对于合同到期未续约，陈先生则表示：“小区的开发企业已经吊销执照，而业委会又还没有成立，合同在2015年到期后，我们就没有了签约的对象，也没有先例是与住户一家一家地签。我们提供了相应的服务，属于事实管理，对拒缴物业费过久的业主，我们也起诉过好多次，追回了物业费。”</p><p>街道办事处：积极督促管理方完善安全措施</p><p>悦涛社区居委会相关负责人表示，在小区日常管理的事务上，遇到了经费、人员、空间等各方面的难点，该居委会不断地与业主及物业公司进行沟通交流，目前，正把小区电动自行车的停放管理作为重点解决的问题，也呼吁业主积极响应行动，排除消防隐患。</p><p><br></p><p>黄埔街道办事处相关负责人向记者表示，黄埔街道办事处一直在推动悦涛雅苑小区业主委员会的成立，去年年底就已成立了物业管理委员会，成员包括业主、街道办、居委会、区住建局以及物业公司的代表，“物委会的成立就是为了推动业委会的成立，下一步会不断地商讨推进措施，一旦业委会组建成功，是否还与现在的物业公司签约，就可以由业委会决定了”。该负责人还表示，将积极督促居委会和物业公司完善小区的安全措施，要求责任方主动作为，响应居民诉求。</p><p>律师说法</p><p>物业服务未达标可争取减少物业费</p><p>无续约合同是否可以不缴纳物业费？记者咨询了北京金诉律师事务所主任王玉臣。王玉臣表示，根据《中华人民共和国民法典》第九百四十八条第一款：“物业服务期限届满后，业主没有依法作出续聘或者另聘物业服务人的决定，物业服务人继续提供物业服务的，原物业服务合同继续有效，但是服务期限为不定期。”</p><p>在物业服务合同到期后双方没有续签，但物业公司仍在提供服务，这种情况下通常双方仍会产生实际的法律关系，双方可以据此享有相关权利。不过，如果物业公司没有依约全面提供物业服务，或者其服务并没有达到相应的标准，诉讼过程中，业主也可以提供相应证据进行抗辩，从而争取减少自身应承担的物业费及违约金等。</p>','/api/upload/1811319092829749249.jpg',null);
insert into `article` values ('4','市政协召开“进一步提升城市小区物业管理水平”专题协商会','物业','650','0','2025-04-10 22:59:00.0','2025-04-10 22:59:00.0',null,null,null,'<p>7月10日下午，烟台市政协围绕“进一步提升城市小区物业管理水平”召开专题协商会议。市政协主席于永信主持会议，副市长李金涛，市政协副主席高君勃，秘书长刘学祥参加会议。</p><p><br></p><p>会上，市政协作了《关于进一步提升城市小区物业管理水平的调研报告》有关情况说明，与会政协委员围绕健全物业管理架构、规范“居业物”闭环运行、培育物业服务骨干企业等方面提出意见建议，市委组织部、编办，市住建局、城管局负责同志作了交流发言。</p><p><br></p><p>于永信强调，物业管理与广大群众生活、工作息息相关，是加速城市化、现代化进程的重要基础，是衡量城市管理水平的重要标志。要持续关注建真言，组织政协委员和专家学者聚焦提升物业管理水平，开展协商议政、民主监督等活动，进一步凝聚共识、助力发展。要跟踪问效促转化，认真落实全过程闭环协商机制，扎实做好协商“后半篇文章”，确保协商成果能够更好发挥作用。要发挥优势解难题，充分发挥界别委员工作室、镇街联络室扎根基层、联系广泛等优势，组织委员走进社区开展协商聚识、服务民生等活动，为我市打造“普惠共享、文明善治”的幸福之城贡献更多智慧和力量。</p><p><br></p><p>李金涛在讲话中指出，要充分认识抓好物业管理提升工作的重要性，把物业管理工作作为重要民生事项，深度融入基层社会治理、网格化治理体系，全力抓好业委会建设、规范“居业物”运行、壮大行业协会、培育骨干企业、加强执法监管等工作，力争全面实现“烟台物业走在前列”的目标，不断提升群众的获得感、幸福感和满意度。</p>','/api/upload/1811318379357667329.jpg',null);
insert into `article` values ('5','江津珞璜镇：提升物业管理服务 解锁基层治理“幸福密码”','物业','966','0','2025-04-10 22:59:00.0','2025-04-10 22:59:00.0',null,null,null,'<p>江津区珞璜镇举办物业管理提升专题培训会暨共建美好家园经验交流会。来自辖区所有物业从业人员、村(社区)书记专干、专职网格员等参会。</p><p>本次培训会特别邀请到重庆市物业管理协会专家崔太群对《重庆市物业管理条例》进行深入剖析和解读，帮助参会人员全面理解物业管理的法律框架和责任义务。</p><p>当天下午，珞璜镇玉观社区党委书记冯明权现场分享玉观社区发挥党建引领作用，积极参与物业纠纷调解，共建和谐社区的成功经验；江津区住建委物管科科长刘义对大修基金使用规范进行详细解读，并分享全区物业管理中的常见问题及解决措施。</p><p>“本次活动特别设置互动环节，参会人员可就实际工作中遇到的问题和困难与专家进行面对面交流。”珞璜镇物业管理办公室主任周聪介绍。</p><p>据悉，为持续推进物业管理与基层治理深度融合，珞璜镇于2023年成立物业管理办公室，并通过组织物业公司“赛马比拼”，调动人大代表、网格、社区力量参与调解，邀请专家开展专题培训等，不断提升辖区物业管理水平和服务质量。</p><p>今年4月，在珞璜镇2024年第一季度物业“赛马比拼”中，辖区所属云篆雅苑小区物业获得第四名，居民的随机抽查满意度很高。可谁能想到，仅仅在去年，云篆雅苑还是264户业主拒缴物业费，欠费金额高达70余万元，垃圾遍地，大门无人看管，物业工作陷入停滞的老大难。</p><p>2023年11月，小区专职网格员刘兰将这一情况上报给玉观社区党委书记冯明权。获悉情况后，珞璜镇启动“网格访-群众议-社区调”的物业矛盾化解机制，以党建引领下的“物业+社区治理”提升基层社会治理水平。</p><p>小区网格员、居民组长、社区两委干部成立9人工作小组，开展“敲门行动”收集居民建议，务求385户入住居民全覆盖，收集梳理出各方建议意见44条。</p><p>最终，在各方出席的“社区评议会”上，大家达成共识，将其中22条建议纳入解决流程；物业公司也拿出诚意，面向所有业主出台优惠政策，每户可享受一年一个月物业费减免优惠。</p><p>一系列措施，使得云篆雅苑的物业工作飞速走上正轨，不仅小区环境迎来大变样，物业和居民之间的矛盾也得以改善。</p><p>“云篆雅苑的变化是我镇共建美好家园的一个缩影。”珞璜镇副镇长黄利表示，接下来，珞璜镇将切实把加强和改进物业管理服务作为保障改善民生，破解基层治理的“幸福密码”，充分发挥党建引领作用，有效调动社会组织、网格、物业企业等“群策群力”力量共同参与居住小区治理，助推珞璜临港产业城高质量发展。(庞俊梅)</p>','/api/upload/1869671573179334656.jpg',null);
insert into `article` values ('6','物业纠纷难调解？江津有群“福管家”','物业','853','0','2025-04-10 22:59:00.0','2025-04-10 22:59:00.0',null,null,null,'<p>“福管家”同双福街道李子社区在小区搭建议事平台，邀请居民共商共议。(受访者供图)</p><p>不满房屋质量和物业服务，拒不缴纳物业费；小区车流量不加控制，居民安全难以保障……今年5月10日，江津区双福街道成立全市首个镇街级物业诉前调解工作室，一群“福管家”专业调解辖区物业相关纠纷，共同推动物业小区矛盾化解。两个月来，调解工作室掰开、揉透了一大批小区内部的“家务事”。</p><p>数量最多、面积最大</p><p>物业纠纷剧增</p><p>全市首个镇街级物业诉前调解工作室因何而来？</p><p>双福街道负责人介绍，随着双福经济社会不断发展，双福城市建设面积不断扩大，现有常住人口约30万人，有居民住宅小区97个、物业小区72个，入驻物业企业63家，住宅管理面积约1690万平方米，是江津区物业企业数量、物业小区数量最多，物业面积最大的街道。</p><p>由于基数庞大，随之而来就是业主和物业公司的纠纷剧增。“一方面，业主以物业服务瑕疵为由不愿或少交费用；另一方面，物业公司往往因经费紧张难以提供优质高效服务，且催费方法简单粗暴。”</p><p>物业纠纷在双福街道辖区矛盾纠纷中占比较大，在实施党建统领基层治理工作中，双福街道党工委结合群众诉求和人大代表、政协委员建议意见，会同江津区人民法院双福法庭率先在诉源治理上实践探索，成立“福管家”物业纠纷诉前调解工作室。</p><p>灵活变通、对症下药</p><p>业主拖欠3年的物业费交清了</p><p>江津区物业协会双福分会秘书长江泽忠是一名专职“福管家”。不久前，江津区法院双福法庭向工作室移交来一个庭前调解案——一洋房小区物业公司状告业主杨鑫拖欠物业费3年，共计1.4万余元。</p><p>有什么矛盾长达3年不能解决？</p><p>江泽忠深入了解后发现，问题出在一棵大叶香樟树上。</p><p>原来，靠近杨鑫家庭院外的公共区域，有一棵大叶香樟树。经年累月，树木太过茂密，夏天长虫、春秋落叶，虫子和叶子都落到杨鑫的院子里，有的还飘进鱼池，让他精心养护的观赏鱼死了好几拨。</p><p>杨鑫要求物业公司移树，物业认为这是开发商栽植的树木，且移栽工程太大。双方各执一词，互不相让。1.4万余元物业费就从2021年开始欠到今年。</p><p>江泽忠又走访矛盾所在小区，寻求解决问题的突破口。“其实，这件事只要解决树枝不再落叶就行了，方法可以灵活一点，修枝不失为一个好办法。”</p><p>江泽忠将杨鑫和物业公司经理约到一起，提出最新解决方案。“打官司耗时耗力，代价过大，彼此各退一步便可以和平解决纠纷。”</p><p>经过江泽忠耐心劝说，双方均表示愿意作出一定的退让。最终达成协议：物业公司负责修枝，以后如树枝过长，也参照此次处理。杨鑫先交一半物业费，物业公司完成修枝后将拖欠物业费补齐。</p><p>6月初，物业公司如期履约，见庭院外一片清爽，杨鑫也爽快地交清了物业费。</p><p>专业人做专业事</p><p>1小时解决小区人车分流问题</p><p>前不久，在工作室“坐班”的江津区政协委员李宪洪和街道物管办工作人员王香浩就迎来了反映问题的业主。</p><p>恒碧社区云的左岸小区因为人车分流问题导致物业和业主出现矛盾，双方多次协调沟通未果，于是将“官司”打到了“福管家”面前。</p><p>李宪洪负责安抚业主，倾听当事人诉求，耐心释法析理。王香浩则迅速赶往相关科室查阅该小区规划图纸，在确定该小区规划设计中预留了人车分流通道后，又迅速赶回工作室。</p><p>“街道查阅了相关规划，你们小区可以实现人车分流。”在王香浩和李宪洪有理有据的调解下，物业向业主作出承诺，将车行道和人行道固定分离，安排专人加强日常管理和巡查。此事解决下来全程仅耗1小时。</p><p>记者了解到，工作室常驻6位“福管家”，均为江津区物业管理协会双福分会。同时，江津区人大代表、政协委员，双福街道和各社区相关负责人，江津区法院双福法庭、双福派出所、双福司法所工作人员也会轮流在此坐镇，实行专业人做专业事，让物业服务纠纷预防在源头、化解在萌芽、解决在前端。</p><p>运行两个月来，“福管家”们还探索建立了“福管家三讲说三理”三级调解机制。第一级主要由社区网格员、网格长、楼栋长等“讲情理”；第二级由江津区物业管理协会双福分会、社区干部、社区法律顾问等“讲道理”；第三级由江津法院双福法庭、江津区物业管理协会双福分会、社区民警、街道相关职能部门“讲法理”，并根据矛盾纠纷化解情况逐步提级直至部门参与、法院判决。</p><p>成立以来，“福管家”物业纠纷诉前调解工作室已顺利解决45件重大物业纠纷，调解满意率100%。</p>','/api/upload/1811319526906658817.jpg',null);
insert into `article_type` values ('1','100','物业','0',null,null,null,'2025-04-10 22:59:00.0','2025-04-10 22:59:00.0');
