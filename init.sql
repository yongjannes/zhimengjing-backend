-- ============================================================
-- 织梦境后端 zhimengjing-backend 初始化 SQL
-- 依据：当前代码中的 41 个 @TableName 实体 + Mapper XML
-- MySQL 8.0+
-- 说明：不建外键，只建索引，避免建表顺序和软删除冲突
-- ============================================================

CREATE DATABASE IF NOT EXISTS `zhimengjing_db`
    DEFAULT CHARACTER SET utf8mb4
    DEFAULT COLLATE utf8mb4_unicode_ci;

USE `zhimengjing_db`;

SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

-- ----------------------------
-- 1. users 用户表
-- ----------------------------
CREATE TABLE IF NOT EXISTS `users` (
    `id` BIGINT NOT NULL COMMENT '主键，MyBatis Plus ASSIGN_ID 雪花ID',
    `create_time` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    `update_time` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
    `username` VARCHAR(64) NOT NULL COMMENT '用户名',
    `nickname` VARCHAR(64) DEFAULT NULL COMMENT '昵称',
    `password` VARCHAR(255) NOT NULL COMMENT '密码，BCrypt',
    `email` VARCHAR(128) DEFAULT NULL COMMENT '邮箱',
    `phone` VARCHAR(32) DEFAULT NULL COMMENT '手机号',
    `avatar` VARCHAR(512) DEFAULT NULL COMMENT '头像URL',
    `gender` TINYINT DEFAULT 0 COMMENT '性别：0未知，1男，2女',
    `birthday` DATETIME DEFAULT NULL COMMENT '生日',
    `province` VARCHAR(64) DEFAULT NULL COMMENT '省份',
    `city` VARCHAR(64) DEFAULT NULL COMMENT '城市',
    `district` VARCHAR(64) DEFAULT NULL COMMENT '区县',
    `address` VARCHAR(255) DEFAULT NULL COMMENT '详细地址',
    `signature` VARCHAR(500) DEFAULT NULL COMMENT '个性签名',
    `user_level` INT DEFAULT 1 COMMENT '用户等级：1普通，2VIP，3高级VIP',
    `user_type` INT DEFAULT 1 COMMENT '用户类型：1普通用户，2企业用户',
    `status` INT DEFAULT 1 COMMENT '状态：0禁用，1正常，2待审核',
    `register_source` VARCHAR(32) DEFAULT NULL COMMENT '注册来源：web/ios/android/miniapp',
    `register_ip` VARCHAR(64) DEFAULT NULL COMMENT '注册IP',
    `last_login_time` DATETIME DEFAULT NULL COMMENT '最后登录时间',
    `last_login_ip` VARCHAR(64) DEFAULT NULL COMMENT '最后登录IP',
    `login_count` INT DEFAULT 0 COMMENT '登录次数',
    `total_points` INT DEFAULT 0 COMMENT '总积分',
    `available_points` INT DEFAULT 0 COMMENT '可用积分',
    `balance` DECIMAL(12,2) DEFAULT 0.00 COMMENT '账户余额',
    `total_consume` DECIMAL(12,2) DEFAULT 0.00 COMMENT '累计消费',
    `is_verified` TINYINT DEFAULT 0 COMMENT '是否实名认证：0否，1是',
    `verified_name` VARCHAR(64) DEFAULT NULL COMMENT '实名认证姓名',
    `verified_card` VARCHAR(64) DEFAULT NULL COMMENT '实名认证身份证号',
    `verified_time` DATETIME DEFAULT NULL COMMENT '实名认证时间',
    `invite_code` VARCHAR(64) DEFAULT NULL COMMENT '邀请码',
    `invited_by` BIGINT DEFAULT NULL COMMENT '邀请人ID',
    `wechat_openid` VARCHAR(128) DEFAULT NULL COMMENT '微信openid',
    `wechat_unionid` VARCHAR(128) DEFAULT NULL COMMENT '微信unionid',
    `qq_openid` VARCHAR(128) DEFAULT NULL COMMENT 'QQ openid',
    `weibo_uid` VARCHAR(128) DEFAULT NULL COMMENT '微博uid',
    `delete_flag` TINYINT NOT NULL DEFAULT 0 COMMENT '逻辑删除：0正常，1已删除',
    `create_by` BIGINT DEFAULT NULL COMMENT '创建人ID',
    `update_by` BIGINT DEFAULT NULL COMMENT '更新人ID',
    PRIMARY KEY (`id`),
    UNIQUE KEY `uk_users_username` (`username`),
    UNIQUE KEY `uk_users_email` (`email`),
    UNIQUE KEY `uk_users_phone` (`phone`),
    UNIQUE KEY `uk_users_invite_code` (`invite_code`),
    UNIQUE KEY `uk_users_wechat_openid` (`wechat_openid`),
    KEY `idx_users_status` (`status`),
    KEY `idx_users_delete_flag` (`delete_flag`),
    KEY `idx_users_invited_by` (`invited_by`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='用户表';

-- ----------------------------
-- 2. admin_users 后台管理员表
-- ----------------------------
CREATE TABLE IF NOT EXISTS `admin_users` (
    `id` BIGINT NOT NULL COMMENT '主键',
    `create_time` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    `update_time` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
    `username` VARCHAR(64) NOT NULL COMMENT '登录账号',
    `password` VARCHAR(255) NOT NULL COMMENT 'BCrypt密码',
    `real_name` VARCHAR(64) DEFAULT NULL COMMENT '真实姓名',
    `email` VARCHAR(128) DEFAULT NULL COMMENT '邮箱',
    `phone` VARCHAR(32) DEFAULT NULL COMMENT '手机号',
    `avatar` VARCHAR(512) DEFAULT NULL COMMENT '头像',
    `role_id` BIGINT DEFAULT NULL COMMENT '角色ID',
    `status` INT DEFAULT 1 COMMENT '状态：0禁用，1正常，2锁定',
    `login_fail_count` INT DEFAULT 0 COMMENT '登录失败次数',
    `last_login_time` DATETIME DEFAULT NULL COMMENT '最后登录时间',
    `last_login_ip` VARCHAR(64) DEFAULT NULL COMMENT '最后登录IP',
    `create_by` BIGINT DEFAULT NULL COMMENT '创建人ID',
    `update_by` BIGINT DEFAULT NULL COMMENT '修改人ID',
    `deleted` TINYINT NOT NULL DEFAULT 0 COMMENT '逻辑删除：0正常，1已删除',
    PRIMARY KEY (`id`),
    UNIQUE KEY `uk_admin_users_username` (`username`),
    KEY `idx_admin_users_role_id` (`role_id`),
    KEY `idx_admin_users_deleted` (`deleted`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='后台管理员表';

-- ----------------------------
-- 3. admin_roles 后台角色表
-- ----------------------------
CREATE TABLE IF NOT EXISTS `admin_roles` (
    `id` BIGINT NOT NULL COMMENT '主键',
    `create_time` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    `update_time` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
    `role_name` VARCHAR(64) NOT NULL COMMENT '角色名称',
    `role_code` VARCHAR(64) NOT NULL COMMENT '角色编码',
    `description` VARCHAR(255) DEFAULT NULL COMMENT '角色描述',
    `permissions` TEXT DEFAULT NULL COMMENT '权限标识JSON数组',
    `is_system` TINYINT DEFAULT 0 COMMENT '是否系统内置：0否，1是',
    `sort_order` INT DEFAULT 0 COMMENT '排序',
    `status` TINYINT DEFAULT 1 COMMENT '状态：0禁用，1启用',
    `deleted` TINYINT NOT NULL DEFAULT 0 COMMENT '逻辑删除：0正常，1已删除',
    PRIMARY KEY (`id`),
    UNIQUE KEY `uk_admin_roles_role_code` (`role_code`),
    KEY `idx_admin_roles_deleted` (`deleted`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='后台角色表';

-- ----------------------------
-- 4. admin_permission 后台权限表
-- ----------------------------
CREATE TABLE IF NOT EXISTS `admin_permission` (
    `id` BIGINT NOT NULL,
    `create_time` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `update_time` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    `permission_code` VARCHAR(128) NOT NULL COMMENT '权限编码',
    `description` VARCHAR(255) DEFAULT NULL COMMENT '权限描述',
    PRIMARY KEY (`id`),
    UNIQUE KEY `uk_admin_permission_code` (`permission_code`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='后台权限表';

-- ----------------------------
-- 5. admin_login_logs 后台登录日志
-- 注意：实体中 createTime/updateTime 标记为 exist=false，因此不建这两列
-- ----------------------------
CREATE TABLE IF NOT EXISTS `admin_login_logs` (
    `id` BIGINT NOT NULL,
    `admin_id` BIGINT DEFAULT NULL COMMENT '管理员ID',
    `username` VARCHAR(64) DEFAULT NULL COMMENT '登录用户名',
    `login_ip` VARCHAR(64) DEFAULT NULL COMMENT '登录IP',
    `user_agent` VARCHAR(512) DEFAULT NULL COMMENT 'User-Agent',
    `login_time` DATETIME DEFAULT NULL COMMENT '登录时间',
    `status` TINYINT DEFAULT NULL COMMENT '状态：0失败，1成功',
    `fail_reason` VARCHAR(255) DEFAULT NULL COMMENT '失败原因',
    PRIMARY KEY (`id`),
    KEY `idx_admin_login_logs_admin_id` (`admin_id`),
    KEY `idx_admin_login_logs_username` (`username`),
    KEY `idx_admin_login_logs_login_time` (`login_time`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='后台登录日志表';

-- ----------------------------
-- 6. admin_operation_logs 后台操作日志
-- 注意：实体中 updateTime 标记为 exist=false，因此不建 update_time
-- ----------------------------
CREATE TABLE IF NOT EXISTS `admin_operation_logs` (
    `id` BIGINT NOT NULL,
    `create_time` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `admin_id` BIGINT DEFAULT NULL,
    `admin_name` VARCHAR(64) DEFAULT NULL,
    `module` VARCHAR(64) DEFAULT NULL,
    `operation` VARCHAR(255) DEFAULT NULL,
    `request_path` VARCHAR(512) DEFAULT NULL,
    `request_method` VARCHAR(16) DEFAULT NULL,
    `request_params` TEXT DEFAULT NULL,
    `response_result` TEXT DEFAULT NULL,
    `ip_address` VARCHAR(64) DEFAULT NULL,
    `execute_time` INT DEFAULT NULL COMMENT '耗时毫秒',
    PRIMARY KEY (`id`),
    KEY `idx_admin_operation_logs_admin_id` (`admin_id`),
    KEY `idx_admin_operation_logs_module` (`module`),
    KEY `idx_admin_operation_logs_create_time` (`create_time`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='后台操作日志表';

-- ----------------------------
-- 7. ai_api_logs AI调用日志
-- ----------------------------
CREATE TABLE IF NOT EXISTS `ai_api_logs` (
    `id` BIGINT NOT NULL,
    `create_time` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `update_time` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    `request_id` VARCHAR(64) NOT NULL COMMENT '请求ID',
    `model_code` VARCHAR(64) DEFAULT NULL,
    `user_id` BIGINT DEFAULT NULL,
    `api_endpoint` VARCHAR(255) DEFAULT NULL,
    `prompt_tokens` INT DEFAULT 0,
    `completion_tokens` INT DEFAULT 0,
    `total_tokens` INT DEFAULT 0,
    `cost` DECIMAL(12,4) DEFAULT 0.0000,
    `response_time` INT DEFAULT NULL,
    `status` VARCHAR(32) DEFAULT NULL,
    `error_msg` TEXT DEFAULT NULL,
    `request_content` TEXT DEFAULT NULL,
    `response_content` TEXT DEFAULT NULL,
    PRIMARY KEY (`id`),
    UNIQUE KEY `uk_ai_api_logs_request_id` (`request_id`),
    KEY `idx_ai_api_logs_model_code` (`model_code`),
    KEY `idx_ai_api_logs_user_id` (`user_id`),
    KEY `idx_ai_api_logs_status` (`status`),
    KEY `idx_ai_api_logs_create_time` (`create_time`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='AI调用日志表';

-- ----------------------------
-- 8. ai_dream_configs AI梦境解析配置
-- ----------------------------
CREATE TABLE IF NOT EXISTS `ai_dream_configs` (
    `id` BIGINT NOT NULL,
    `create_time` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `update_time` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    `model_code` VARCHAR(64) NOT NULL COMMENT '模型编码',
    `analysis_mode` VARCHAR(32) DEFAULT 'comprehensive',
    `analysis_depth` VARCHAR(32) DEFAULT 'detailed',
    `language_style` VARCHAR(32) DEFAULT 'friendly',
    `analysis_length` VARCHAR(32) DEFAULT 'medium',
    `enable_emotion_analysis` TINYINT(1) DEFAULT 1,
    `enable_tag_generation` TINYINT(1) DEFAULT 1,
    `enable_suggestion` TINYINT(1) DEFAULT 1,
    `custom_prompt` TEXT DEFAULT NULL,
    `is_active` TINYINT(1) DEFAULT 0,
    `delete_flag` TINYINT NOT NULL DEFAULT 0,
    PRIMARY KEY (`id`),
    UNIQUE KEY `uk_ai_dream_configs_model_code` (`model_code`),
    KEY `idx_ai_dream_configs_active` (`is_active`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='AI梦境解析配置表';

-- ----------------------------
-- 9. ai_models AI模型配置
-- ----------------------------
CREATE TABLE IF NOT EXISTS `ai_models` (
    `id` BIGINT NOT NULL,
    `create_time` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `update_time` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    `model_code` VARCHAR(64) NOT NULL COMMENT '模型编码',
    `model_name` VARCHAR(128) DEFAULT NULL,
    `api_key` VARCHAR(255) DEFAULT NULL,
    `provider` VARCHAR(64) DEFAULT NULL,
    `api_endpoint` VARCHAR(255) DEFAULT NULL,
    `model_type` VARCHAR(32) DEFAULT NULL,
    `max_tokens` INT DEFAULT NULL,
    `cost_per_1k_tokens` DECIMAL(12,6) DEFAULT NULL,
    `temperature` DECIMAL(5,2) DEFAULT NULL,
    `is_available` TINYINT(1) DEFAULT 1,
    `is_default` TINYINT(1) DEFAULT 0,
    `description` VARCHAR(500) DEFAULT NULL,
    `delete_flag` TINYINT NOT NULL DEFAULT 0,
    PRIMARY KEY (`id`),
    UNIQUE KEY `uk_ai_models_model_code` (`model_code`),
    KEY `idx_ai_models_provider` (`provider`),
    KEY `idx_ai_models_delete_flag` (`delete_flag`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='AI模型表';

-- ----------------------------
-- 10. ai_prompt_templates AI提示词模板
-- ----------------------------
CREATE TABLE IF NOT EXISTS `ai_prompt_templates` (
    `id` BIGINT NOT NULL,
    `create_time` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `update_time` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    `template_code` VARCHAR(64) NOT NULL,
    `template_name` VARCHAR(128) DEFAULT NULL,
    `template_content` TEXT DEFAULT NULL,
    `template_type` VARCHAR(64) DEFAULT NULL,
    `variables` TEXT DEFAULT NULL COMMENT '变量定义JSON',
    `model_code` VARCHAR(64) DEFAULT NULL,
    `version` INT DEFAULT 1,
    `is_active` TINYINT(1) DEFAULT 1,
    `created_by` BIGINT DEFAULT NULL,
    `delete_flag` TINYINT NOT NULL DEFAULT 0,
    PRIMARY KEY (`id`),
    UNIQUE KEY `uk_ai_prompt_templates_code` (`template_code`),
    KEY `idx_ai_prompt_templates_type` (`template_type`),
    KEY `idx_ai_prompt_templates_model` (`model_code`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='AI提示词模板表';

-- ----------------------------
-- 11. ai_usage_statistics AI使用统计
-- ----------------------------
CREATE TABLE IF NOT EXISTS `ai_usage_statistics` (
    `id` BIGINT NOT NULL,
    `create_time` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `update_time` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    `stat_date` DATE NOT NULL,
    `model_code` VARCHAR(64) NOT NULL,
    `total_requests` INT DEFAULT 0,
    `success_requests` INT DEFAULT 0,
    `failed_requests` INT DEFAULT 0,
    `total_tokens` BIGINT DEFAULT 0,
    `total_cost` DECIMAL(14,4) DEFAULT 0.0000,
    `avg_response_time` INT DEFAULT 0,
    PRIMARY KEY (`id`),
    UNIQUE KEY `uk_ai_usage_statistics_date_model` (`stat_date`, `model_code`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='AI使用统计表';

-- ----------------------------
-- 12. community_comments 社区评论
-- ----------------------------
CREATE TABLE IF NOT EXISTS `community_comments` (
    `id` BIGINT NOT NULL AUTO_INCREMENT COMMENT '主键，AUTO',
    `create_time` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `update_time` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    `post_id` BIGINT DEFAULT NULL,
    `user_id` BIGINT DEFAULT NULL,
    `parent_id` BIGINT DEFAULT NULL,
    `reply_to_user_id` BIGINT DEFAULT NULL,
    `content` TEXT DEFAULT NULL,
    `content_text` TEXT DEFAULT NULL,
    `images` TEXT DEFAULT NULL,
    `like_count` INT DEFAULT 0,
    `reply_count` INT DEFAULT 0,
    `is_anonymous` TINYINT(1) DEFAULT 0,
    `status` INT DEFAULT 0 COMMENT '0待审核，1已通过，2已拒绝',
    `reject_reason` VARCHAR(500) DEFAULT NULL,
    `admin_remark` VARCHAR(500) DEFAULT NULL,
    PRIMARY KEY (`id`),
    KEY `idx_community_comments_post_id` (`post_id`),
    KEY `idx_community_comments_user_id` (`user_id`),
    KEY `idx_community_comments_parent_id` (`parent_id`),
    KEY `idx_community_comments_status` (`status`),
    KEY `idx_community_comments_create_time` (`create_time`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='社区评论表';

-- ----------------------------
-- 13. community_posts 社区帖子
-- ----------------------------
CREATE TABLE IF NOT EXISTS `community_posts` (
    `id` BIGINT NOT NULL COMMENT '主键',
    `create_time` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `update_time` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    `user_id` BIGINT DEFAULT NULL,
    `title` VARCHAR(255) DEFAULT NULL,
    `content` TEXT DEFAULT NULL,
    `content_text` TEXT DEFAULT NULL,
    `images` TEXT DEFAULT NULL COMMENT '图片URL JSON',
    `tags` TEXT DEFAULT NULL COMMENT '标签 JSON',
    `category_id` INT DEFAULT NULL,
    `view_count` INT DEFAULT 0,
    `like_count` INT DEFAULT 0,
    `comment_count` INT DEFAULT 0,
    `share_count` INT DEFAULT 0,
    `collect_count` INT DEFAULT 0,
    `is_top` TINYINT DEFAULT 0,
    `is_hot` TINYINT DEFAULT 0,
    `is_anonymous` TINYINT DEFAULT 0,
    `status` INT DEFAULT 0 COMMENT '0待审核，1已通过，2已拒绝，3已删除',
    `reject_reason` VARCHAR(500) DEFAULT NULL,
    `admin_remark` VARCHAR(500) DEFAULT NULL,
    `published_at` DATETIME DEFAULT NULL,
    `last_commented_at` DATETIME DEFAULT NULL,
    `deleted` TINYINT NOT NULL DEFAULT 0,
    PRIMARY KEY (`id`),
    KEY `idx_community_posts_user_id` (`user_id`),
    KEY `idx_community_posts_category_id` (`category_id`),
    KEY `idx_community_posts_status` (`status`),
    KEY `idx_community_posts_top_hot` (`is_top`, `is_hot`),
    KEY `idx_community_posts_create_time` (`create_time`),
    KEY `idx_community_posts_deleted` (`deleted`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='社区帖子表';

-- ----------------------------
-- 14. community_rules 社区规则
-- ----------------------------
CREATE TABLE IF NOT EXISTS `community_rules` (
    `id` BIGINT NOT NULL AUTO_INCREMENT,
    `create_time` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `update_time` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    `rule_title` VARCHAR(255) DEFAULT NULL,
    `rule_content` TEXT DEFAULT NULL,
    `rule_type` INT DEFAULT NULL,
    `priority` INT DEFAULT 0,
    `is_active` TINYINT(1) DEFAULT 1,
    `effective_start_time` DATETIME DEFAULT NULL,
    `effective_end_time` DATETIME DEFAULT NULL,
    `created_by` BIGINT DEFAULT NULL,
    `updated_by` BIGINT DEFAULT NULL,
    PRIMARY KEY (`id`),
    KEY `idx_community_rules_active` (`is_active`),
    KEY `idx_community_rules_priority` (`priority`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='社区规则表';

-- ----------------------------
-- 15. config_change_history 配置变更历史
-- ----------------------------
CREATE TABLE IF NOT EXISTS `config_change_history` (
    `id` BIGINT NOT NULL,
    `create_time` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `update_time` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    `config_key` VARCHAR(128) DEFAULT NULL,
    `old_value` TEXT DEFAULT NULL,
    `new_value` TEXT DEFAULT NULL,
    `change_type` VARCHAR(64) DEFAULT NULL,
    `change_reason` VARCHAR(500) DEFAULT NULL,
    `changed_by` BIGINT DEFAULT NULL,
    `change_time` DATETIME DEFAULT NULL,
    `ip_address` VARCHAR(64) DEFAULT NULL,
    `user_agent` VARCHAR(512) DEFAULT NULL,
    `delete_flag` TINYINT NOT NULL DEFAULT 0,
    PRIMARY KEY (`id`),
    KEY `idx_config_change_history_key` (`config_key`),
    KEY `idx_config_change_history_user` (`changed_by`),
    KEY `idx_config_change_history_time` (`change_time`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='配置变更历史表';

-- ----------------------------
-- 16. content_reports 内容举报
-- ----------------------------
CREATE TABLE IF NOT EXISTS `content_reports` (
    `id` BIGINT NOT NULL AUTO_INCREMENT,
    `create_time` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `update_time` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    `reporter_user_id` BIGINT DEFAULT NULL,
    `content_type` INT DEFAULT NULL COMMENT '1帖子，2评论',
    `content_id` BIGINT DEFAULT NULL,
    `reported_user_id` BIGINT DEFAULT NULL,
    `report_type` INT DEFAULT NULL,
    `report_reason` VARCHAR(1000) DEFAULT NULL,
    `evidence_images` TEXT DEFAULT NULL,
    `status` INT DEFAULT 0 COMMENT '0待处理，1已处理，2驳回',
    `handler_admin_id` BIGINT DEFAULT NULL,
    `handle_result` VARCHAR(1000) DEFAULT NULL,
    `handle_time` DATETIME DEFAULT NULL,
    PRIMARY KEY (`id`),
    KEY `idx_content_reports_reporter` (`reporter_user_id`),
    KEY `idx_content_reports_content` (`content_type`, `content_id`),
    KEY `idx_content_reports_status` (`status`),
    KEY `idx_content_reports_create_time` (`create_time`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='内容举报表';

-- ----------------------------
-- 17. dream_categories 梦境分类
-- ----------------------------
CREATE TABLE IF NOT EXISTS `dream_categories` (
    `id` BIGINT NOT NULL,
    `create_time` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `update_time` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    `name` VARCHAR(128) NOT NULL,
    `description` VARCHAR(500) DEFAULT NULL,
    `icon` VARCHAR(255) DEFAULT NULL,
    `color` VARCHAR(32) DEFAULT NULL,
    `parent_id` INT DEFAULT 0,
    `level` INT DEFAULT 1,
    `sort_order` INT DEFAULT 0,
    `is_active` TINYINT(1) DEFAULT 1,
    `is_system` TINYINT(1) DEFAULT 0,
    `dream_count` INT DEFAULT 0,
    `sub_category_count` INT DEFAULT 0,
    `created_by` BIGINT DEFAULT NULL,
    `updated_by` BIGINT DEFAULT NULL,
    `delete_flag` TINYINT NOT NULL DEFAULT 0,
    PRIMARY KEY (`id`),
    KEY `idx_dream_categories_parent` (`parent_id`),
    KEY `idx_dream_categories_level` (`level`),
    KEY `idx_dream_categories_sort` (`sort_order`),
    KEY `idx_dream_categories_delete_flag` (`delete_flag`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='梦境分类表';

-- ----------------------------
-- 18. dream_category_attributes 梦境分类属性
-- ----------------------------
CREATE TABLE IF NOT EXISTS `dream_category_attributes` (
    `id` BIGINT NOT NULL,
    `create_time` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `update_time` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    `category_id` BIGINT DEFAULT NULL,
    `attribute_name` VARCHAR(128) DEFAULT NULL,
    `attribute_type` VARCHAR(32) DEFAULT NULL,
    `attribute_value` TEXT DEFAULT NULL,
    `is_required` TINYINT(1) DEFAULT 0,
    `is_searchable` TINYINT(1) DEFAULT 0,
    `sort_order` INT DEFAULT 0,
    PRIMARY KEY (`id`),
    KEY `idx_dream_category_attributes_category` (`category_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='梦境分类属性表';

-- ----------------------------
-- 19. dream_category_relations 梦境分类层级关系
-- ----------------------------
CREATE TABLE IF NOT EXISTS `dream_category_relations` (
    `id` BIGINT NOT NULL AUTO_INCREMENT,
    `create_time` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `update_time` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    `ancestor_id` BIGINT DEFAULT NULL,
    `descendant_id` BIGINT DEFAULT NULL,
    `distance` INT DEFAULT NULL,
    PRIMARY KEY (`id`),
    UNIQUE KEY `uk_dream_category_relations_pair` (`ancestor_id`, `descendant_id`),
    KEY `idx_dream_category_relations_descendant` (`descendant_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='梦境分类关系表';

-- ----------------------------
-- 20. dream_categories_statistics 梦境分类统计
-- ----------------------------
CREATE TABLE IF NOT EXISTS `dream_categories_statistics` (
    `id` BIGINT NOT NULL AUTO_INCREMENT,
    `create_time` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `update_time` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    `category_id` BIGINT NOT NULL,
    `total_dreams` INT DEFAULT 0,
    `public_dreams` INT DEFAULT 0,
    `private_dreams` INT DEFAULT 0,
    `approved_dreams` INT DEFAULT 0,
    `pending_dreams` INT DEFAULT 0,
    `rejected_dreams` INT DEFAULT 0,
    `avg_sleep_quality` DECIMAL(5,2) DEFAULT NULL,
    `avg_lucidity_level` DECIMAL(5,2) DEFAULT NULL,
    `last_calculated` DATETIME DEFAULT NULL,
    PRIMARY KEY (`id`),
    UNIQUE KEY `uk_dream_categories_statistics_category` (`category_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='梦境分类统计表';

-- ----------------------------
-- 21. dream_records 梦境记录
-- ----------------------------
CREATE TABLE IF NOT EXISTS `dream_records` (
    `id` BIGINT NOT NULL,
    `create_time` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `update_time` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    `user_id` BIGINT DEFAULT NULL,
    `title` VARCHAR(255) DEFAULT NULL,
    `content` TEXT DEFAULT NULL,
    `category_id` INT DEFAULT NULL,
    `mood_before` VARCHAR(128) DEFAULT NULL,
    `mood_after` VARCHAR(128) DEFAULT NULL,
    `sleep_quality` INT DEFAULT NULL,
    `dream_date` DATE DEFAULT NULL,
    `record_date` DATETIME DEFAULT NULL,
    `lucidity_level` INT DEFAULT NULL,
    `is_recurring` TINYINT DEFAULT 0,
    `recurring_count` INT DEFAULT 0,
    `status` INT DEFAULT 0 COMMENT '实体注释：0未审核/草稿，1已审核/公开；Mapper统计使用2待审核、3已审核、4已拒绝',
    `review_notes` VARCHAR(1000) DEFAULT NULL,
    `reviewer_id` BIGINT DEFAULT NULL,
    `reviewed_at` DATETIME DEFAULT NULL,
    `view_count` INT DEFAULT 0,
    `like_count` INT DEFAULT 0,
    `share_count` INT DEFAULT 0,
    `is_public` TINYINT DEFAULT 0,
    `is_anonymous` TINYINT DEFAULT 0,
    `delete_flag` TINYINT NOT NULL DEFAULT 0,
    PRIMARY KEY (`id`),
    KEY `idx_dream_records_user_id` (`user_id`),
    KEY `idx_dream_records_category_id` (`category_id`),
    KEY `idx_dream_records_status` (`status`),
    KEY `idx_dream_records_dream_date` (`dream_date`),
    KEY `idx_dream_records_delete_flag` (`delete_flag`),
    KEY `idx_dream_records_create_time` (`create_time`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='梦境记录表';

-- ----------------------------
-- 22. dream_review_logs 梦境审核日志
-- ----------------------------
CREATE TABLE IF NOT EXISTS `dream_review_logs` (
    `id` BIGINT NOT NULL,
    `create_time` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `update_time` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    `dream_id` BIGINT DEFAULT NULL,
    `reviewer_id` BIGINT DEFAULT NULL,
    `action` VARCHAR(64) DEFAULT NULL,
    `previous_status` INT DEFAULT NULL,
    `new_status` INT DEFAULT NULL,
    `reason` VARCHAR(1000) DEFAULT NULL,
    PRIMARY KEY (`id`),
    KEY `idx_dream_review_logs_dream_id` (`dream_id`),
    KEY `idx_dream_review_logs_reviewer_id` (`reviewer_id`),
    KEY `idx_dream_review_logs_create_time` (`create_time`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='梦境审核日志表';

-- ----------------------------
-- 23. dream_tags 梦境标签
-- ----------------------------
CREATE TABLE IF NOT EXISTS `dream_tags` (
    `id` BIGINT NOT NULL,
    `create_time` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `update_time` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    `name` VARCHAR(128) NOT NULL,
    `color` VARCHAR(32) DEFAULT NULL,
    `description` VARCHAR(500) DEFAULT NULL,
    `usage_count` INT DEFAULT 0,
    `is_active` TINYINT(1) DEFAULT 1,
    `delete_flag` TINYINT NOT NULL DEFAULT 0,
    PRIMARY KEY (`id`),
    UNIQUE KEY `uk_dream_tags_name` (`name`),
    KEY `idx_dream_tags_delete_flag` (`delete_flag`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='梦境标签表';

-- ----------------------------
-- 24. dream_tag_relations 梦境标签关联
-- ----------------------------
CREATE TABLE IF NOT EXISTS `dream_tag_relations` (
    `id` BIGINT NOT NULL,
    `create_time` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `update_time` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    `dream_id` BIGINT NOT NULL,
    `tag_id` BIGINT NOT NULL,
    `relevance_score` DECIMAL(5,2) DEFAULT 1.00,
    `delete_flag` TINYINT NOT NULL DEFAULT 0,
    PRIMARY KEY (`id`),
    UNIQUE KEY `uk_dream_tag_relations_pair` (`dream_id`, `tag_id`, `delete_flag`),
    KEY `idx_dream_tag_relations_tag_id` (`tag_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='梦境标签关联表';

-- ----------------------------
-- 25. report_complaints 报告投诉
-- ----------------------------
CREATE TABLE IF NOT EXISTS `report_complaints` (
    `id` BIGINT NOT NULL,
    `create_time` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `update_time` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    `report_id` BIGINT DEFAULT NULL,
    `complainant_id` BIGINT DEFAULT NULL,
    `complaint_type` VARCHAR(64) DEFAULT NULL,
    `complaint_reason` TEXT DEFAULT NULL,
    `complaint_status` VARCHAR(32) DEFAULT 'PENDING',
    `handler_id` BIGINT DEFAULT NULL,
    `handle_result` TEXT DEFAULT NULL,
    `handled_at` DATETIME DEFAULT NULL,
    `delete_flag` TINYINT NOT NULL DEFAULT 0,
    PRIMARY KEY (`id`),
    KEY `idx_report_complaints_report_id` (`report_id`),
    KEY `idx_report_complaints_status` (`complaint_status`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='报告投诉表';

-- ----------------------------
-- 26. report_reviews 报告审核记录
-- ----------------------------
CREATE TABLE IF NOT EXISTS `report_reviews` (
    `id` BIGINT NOT NULL,
    `create_time` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `update_time` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    `report_id` BIGINT DEFAULT NULL,
    `reviewer_id` BIGINT DEFAULT NULL,
    `review_status` VARCHAR(32) DEFAULT 'PENDING',
    `review_result` TEXT DEFAULT NULL,
    `review_score` INT DEFAULT NULL,
    `review_comment` TEXT DEFAULT NULL,
    `violation_type` VARCHAR(64) DEFAULT NULL,
    `violation_details` TEXT DEFAULT NULL,
    `is_appealed` TINYINT(1) DEFAULT 0,
    `appeal_result` VARCHAR(255) DEFAULT NULL,
    `reviewed_at` DATETIME DEFAULT NULL,
    `delete_flag` TINYINT NOT NULL DEFAULT 0,
    PRIMARY KEY (`id`),
    KEY `idx_report_reviews_report_id` (`report_id`),
    KEY `idx_report_reviews_reviewer_id` (`reviewer_id`),
    KEY `idx_report_reviews_status` (`review_status`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='报告审核记录表';

-- ----------------------------
-- 27. reviewers 审核员
-- ----------------------------
CREATE TABLE IF NOT EXISTS `reviewers` (
    `id` BIGINT NOT NULL,
    `create_time` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `update_time` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    `user_id` BIGINT DEFAULT NULL,
    `reviewer_name` VARCHAR(64) DEFAULT NULL,
    `reviewer_level` INT DEFAULT 1,
    `is_active` TINYINT(1) DEFAULT 1,
    `delete_flag` TINYINT NOT NULL DEFAULT 0,
    PRIMARY KEY (`id`),
    UNIQUE KEY `uk_reviewers_user_id` (`user_id`),
    KEY `idx_reviewers_active` (`is_active`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='审核员表';

-- ----------------------------
-- 28. review_statistics 审核统计
-- ----------------------------
CREATE TABLE IF NOT EXISTS `review_statistics` (
    `id` BIGINT NOT NULL,
    `create_time` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `update_time` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    `stat_date` DATE NOT NULL,
    `reviewer_id` BIGINT NOT NULL,
    `reviewed_count` INT DEFAULT 0,
    `approved_count` INT DEFAULT 0,
    `rejected_count` INT DEFAULT 0,
    `violation_count` INT DEFAULT 0,
    `avg_review_time` INT DEFAULT 0,
    PRIMARY KEY (`id`),
    UNIQUE KEY `uk_review_statistics_date_reviewer` (`stat_date`, `reviewer_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='审核统计表';

-- ----------------------------
-- 29. sensitive_words 敏感词
-- ----------------------------
CREATE TABLE IF NOT EXISTS `sensitive_words` (
    `id` BIGINT NOT NULL AUTO_INCREMENT,
    `create_time` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `update_time` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    `word` VARCHAR(128) NOT NULL,
    `word_type` INT DEFAULT NULL,
    `severity_level` INT DEFAULT 0,
    `replacement_word` VARCHAR(128) DEFAULT NULL,
    `is_active` TINYINT(1) DEFAULT 1,
    `created_by` BIGINT DEFAULT NULL,
    `updated_by` BIGINT DEFAULT NULL,
    PRIMARY KEY (`id`),
    UNIQUE KEY `uk_sensitive_words_word` (`word`),
    KEY `idx_sensitive_words_active` (`is_active`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='敏感词表';

-- ----------------------------
-- 30. system_backups 系统备份
-- ----------------------------
CREATE TABLE IF NOT EXISTS `system_backups` (
    `id` BIGINT NOT NULL,
    `create_time` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `update_time` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    `backup_name` VARCHAR(128) DEFAULT NULL,
    `backup_type` VARCHAR(64) DEFAULT NULL,
    `backup_size` BIGINT DEFAULT NULL,
    `file_path` VARCHAR(512) DEFAULT NULL,
    `backup_status` VARCHAR(32) DEFAULT NULL,
    `error_message` TEXT DEFAULT NULL,
    `start_time` DATETIME DEFAULT NULL,
    `end_time` DATETIME DEFAULT NULL,
    `created_by` BIGINT DEFAULT NULL,
    `delete_flag` TINYINT NOT NULL DEFAULT 0,
    PRIMARY KEY (`id`),
    KEY `idx_system_backups_status` (`backup_status`),
    KEY `idx_system_backups_create_time` (`create_time`),
    KEY `idx_system_backups_delete_flag` (`delete_flag`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='系统备份表';

-- ----------------------------
-- 31. system_logs 系统日志
-- ----------------------------
CREATE TABLE IF NOT EXISTS `system_logs` (
    `id` BIGINT NOT NULL,
    `create_time` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `update_time` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    `log_level` VARCHAR(16) DEFAULT NULL,
    `module` VARCHAR(64) DEFAULT NULL,
    `operation` VARCHAR(255) DEFAULT NULL,
    `request_url` VARCHAR(512) DEFAULT NULL,
    `request_method` VARCHAR(16) DEFAULT NULL,
    `request_params` TEXT DEFAULT NULL,
    `response_result` TEXT DEFAULT NULL,
    `error_message` TEXT DEFAULT NULL,
    `user_id` BIGINT DEFAULT NULL,
    `user_ip` VARCHAR(64) DEFAULT NULL,
    `user_agent` VARCHAR(512) DEFAULT NULL,
    `execution_time` INT DEFAULT NULL,
    `delete_flag` TINYINT NOT NULL DEFAULT 0,
    PRIMARY KEY (`id`),
    KEY `idx_system_logs_level` (`log_level`),
    KEY `idx_system_logs_module` (`module`),
    KEY `idx_system_logs_user_id` (`user_id`),
    KEY `idx_system_logs_create_time` (`create_time`),
    KEY `idx_system_logs_delete_flag` (`delete_flag`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='系统日志表';

-- ----------------------------
-- 32. system_settings 系统配置
-- ----------------------------
CREATE TABLE IF NOT EXISTS `system_settings` (
    `id` BIGINT NOT NULL,
    `create_time` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `update_time` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    `setting_key` VARCHAR(128) NOT NULL,
    `setting_value` TEXT DEFAULT NULL,
    `setting_type` VARCHAR(64) DEFAULT NULL,
    `category` VARCHAR(64) DEFAULT NULL,
    `description` VARCHAR(500) DEFAULT NULL,
    `is_encrypted` TINYINT(1) DEFAULT 0,
    `is_system` TINYINT(1) DEFAULT 0,
    `delete_flag` TINYINT NOT NULL DEFAULT 0,
    PRIMARY KEY (`id`),
    UNIQUE KEY `uk_system_settings_key` (`setting_key`, `delete_flag`),
    KEY `idx_system_settings_category` (`category`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='系统配置表';

-- ----------------------------
-- 33. third_party_services 第三方服务配置
-- ----------------------------
CREATE TABLE IF NOT EXISTS `third_party_services` (
    `id` BIGINT NOT NULL,
    `create_time` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `update_time` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    `service_name` VARCHAR(128) DEFAULT NULL,
    `service_type` VARCHAR(64) DEFAULT NULL,
    `config_data` TEXT DEFAULT NULL COMMENT 'JSON配置',
    `is_active` TINYINT(1) DEFAULT 0,
    `priority` INT DEFAULT 0,
    `description` VARCHAR(500) DEFAULT NULL,
    `last_test_time` DATETIME DEFAULT NULL,
    `test_result` TEXT DEFAULT NULL,
    `test_error` TEXT DEFAULT NULL,
    `delete_flag` TINYINT NOT NULL DEFAULT 0,
    PRIMARY KEY (`id`),
    KEY `idx_third_party_services_type` (`service_type`),
    KEY `idx_third_party_services_active` (`is_active`),
    KEY `idx_third_party_services_priority` (`priority`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='第三方服务配置表';

-- ----------------------------
-- 34. user_tags 用户标签
-- ----------------------------
CREATE TABLE IF NOT EXISTS `user_tags` (
    `id` BIGINT NOT NULL,
    `create_time` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `update_time` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    `tag_name` VARCHAR(64) NOT NULL,
    `tag_code` VARCHAR(64) NOT NULL,
    `tag_type` INT DEFAULT 2 COMMENT '1系统标签，2自定义标签',
    `color` VARCHAR(32) DEFAULT NULL,
    `description` VARCHAR(500) DEFAULT NULL,
    `is_system` TINYINT DEFAULT 0,
    `sort_order` INT DEFAULT 0,
    `status` TINYINT DEFAULT 1,
    `create_by` BIGINT DEFAULT NULL,
    `update_by` BIGINT DEFAULT NULL,
    PRIMARY KEY (`id`),
    UNIQUE KEY `uk_user_tags_tag_code` (`tag_code`),
    KEY `idx_user_tags_status` (`status`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='用户标签表';

-- ----------------------------
-- 35. vip_levels VIP等级
-- ----------------------------
CREATE TABLE IF NOT EXISTS `vip_levels` (
    `id` BIGINT NOT NULL,
    `create_time` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `update_time` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    `level_code` VARCHAR(64) NOT NULL,
    `level_name` VARCHAR(64) DEFAULT NULL,
    `level_order` INT DEFAULT 0,
    `monthly_price` DECIMAL(12,2) DEFAULT 0.00,
    `quarterly_price` DECIMAL(12,2) DEFAULT 0.00,
    `yearly_price` DECIMAL(12,2) DEFAULT 0.00,
    `discount_rate` DECIMAL(5,2) DEFAULT 1.00,
    `daily_analysis_limit` INT DEFAULT NULL,
    `storage_space_mb` INT DEFAULT NULL,
    `ai_model_access` TEXT DEFAULT NULL,
    `priority_support` TINYINT(1) DEFAULT 0,
    `ad_free` TINYINT(1) DEFAULT 0,
    `advanced_features` TEXT DEFAULT NULL,
    `description` VARCHAR(500) DEFAULT NULL,
    `is_active` TINYINT(1) DEFAULT 1,
    `delete_flag` TINYINT NOT NULL DEFAULT 0,
    PRIMARY KEY (`id`),
    UNIQUE KEY `uk_vip_levels_level_code` (`level_code`),
    KEY `idx_vip_levels_order` (`level_order`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='VIP等级表';

-- ----------------------------
-- 36. vip_members VIP会员
-- ----------------------------
CREATE TABLE IF NOT EXISTS `vip_members` (
    `id` BIGINT NOT NULL,
    `create_time` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `update_time` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    `user_id` BIGINT DEFAULT NULL,
    `level_id` BIGINT DEFAULT NULL,
    `membership_no` VARCHAR(64) NOT NULL,
    `status` VARCHAR(32) DEFAULT NULL,
    `start_date` DATE DEFAULT NULL,
    `expire_date` DATE DEFAULT NULL,
    `auto_renew` TINYINT(1) DEFAULT 0,
    `total_paid_amount` DECIMAL(12,2) DEFAULT 0.00,
    `remaining_analysis_count` INT DEFAULT 0,
    `used_analysis_count` INT DEFAULT 0,
    `upgrade_date` DATETIME DEFAULT NULL,
    `downgrade_date` DATETIME DEFAULT NULL,
    `last_payment_date` DATETIME DEFAULT NULL,
    `delete_flag` TINYINT NOT NULL DEFAULT 0,
    PRIMARY KEY (`id`),
    UNIQUE KEY `uk_vip_members_membership_no` (`membership_no`),
    KEY `idx_vip_members_user_id` (`user_id`),
    KEY `idx_vip_members_level_id` (`level_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='VIP会员表';

-- ----------------------------
-- 37. vip_orders VIP订单
-- ----------------------------
CREATE TABLE IF NOT EXISTS `vip_orders` (
    `id` BIGINT NOT NULL,
    `create_time` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `update_time` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    `order_no` VARCHAR(64) NOT NULL,
    `user_id` BIGINT DEFAULT NULL,
    `level_id` BIGINT DEFAULT NULL,
    `order_type` VARCHAR(32) DEFAULT NULL,
    `duration_months` INT DEFAULT NULL,
    `original_amount` DECIMAL(12,2) DEFAULT 0.00,
    `payable_amount` DECIMAL(12,2) DEFAULT 0.00,
    `paid_amount` DECIMAL(12,2) DEFAULT 0.00,
    `discount_amount` DECIMAL(12,2) DEFAULT 0.00,
    `coupon_id` BIGINT DEFAULT NULL,
    `payment_method` VARCHAR(32) DEFAULT NULL,
    `payment_status` VARCHAR(32) DEFAULT NULL,
    `payment_time` DATETIME DEFAULT NULL,
    `payment_transaction_id` VARCHAR(128) DEFAULT NULL,
    `refund_status` VARCHAR(32) DEFAULT NULL,
    `refund_amount` DECIMAL(12,2) DEFAULT 0.00,
    `refund_time` DATETIME DEFAULT NULL,
    `refund_reason` VARCHAR(500) DEFAULT NULL,
    `order_status` VARCHAR(32) DEFAULT NULL,
    `auto_renew` TINYINT(1) DEFAULT 0,
    `renew_remind_sent` TINYINT(1) DEFAULT 0,
    `expired_remind_sent` TINYINT(1) DEFAULT 0,
    `delete_flag` TINYINT NOT NULL DEFAULT 0,
    PRIMARY KEY (`id`),
    UNIQUE KEY `uk_vip_orders_order_no` (`order_no`),
    KEY `idx_vip_orders_user_id` (`user_id`),
    KEY `idx_vip_orders_level_id` (`level_id`),
    KEY `idx_vip_orders_payment_status` (`payment_status`),
    KEY `idx_vip_orders_create_time` (`create_time`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='VIP订单表';

-- ----------------------------
-- 38. dim_dream_content 梦境内容维度表
-- ----------------------------
CREATE TABLE IF NOT EXISTS `dim_dream_content` (
    `id` BIGINT NOT NULL,
    `create_time` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `update_time` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    `user_id` BIGINT DEFAULT NULL,
    `content_text` TEXT DEFAULT NULL,
    `emotion_score` DECIMAL(5,4) DEFAULT NULL COMMENT '-1.0 到 1.0',
    `emotion_label` VARCHAR(32) DEFAULT NULL,
    `keyword_list` TEXT DEFAULT NULL,
    `category_list` TEXT DEFAULT NULL,
    `content_length` INT DEFAULT 0,
    `image_count` INT DEFAULT 0,
    `created_date` DATE DEFAULT NULL,
    `delete_flag` TINYINT NOT NULL DEFAULT 0,
    PRIMARY KEY (`id`),
    KEY `idx_dim_dream_content_user_id` (`user_id`),
    KEY `idx_dim_dream_content_created_date` (`created_date`),
    KEY `idx_dim_dream_content_delete_flag` (`delete_flag`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='梦境内容维度表';

-- ----------------------------
-- 39. ml_models 机器学习模型表
-- ----------------------------
CREATE TABLE IF NOT EXISTS `ml_models` (
    `id` BIGINT NOT NULL,
    `create_time` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `update_time` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    `model_name` VARCHAR(128) NOT NULL,
    `model_type` VARCHAR(64) DEFAULT NULL,
    `model_version` VARCHAR(64) NOT NULL,
    `algorithm_name` VARCHAR(64) DEFAULT NULL,
    `model_parameters` TEXT DEFAULT NULL,
    `training_data_size` BIGINT DEFAULT 0,
    `accuracy_score` DECIMAL(7,6) DEFAULT NULL,
    `precision_score` DECIMAL(7,6) DEFAULT NULL,
    `recall_score` DECIMAL(7,6) DEFAULT NULL,
    `f1_score` DECIMAL(7,6) DEFAULT NULL,
    `model_file_path` VARCHAR(512) DEFAULT NULL,
    `model_status` VARCHAR(32) DEFAULT NULL,
    `deployed_at` DATETIME DEFAULT NULL,
    `delete_flag` TINYINT NOT NULL DEFAULT 0,
    PRIMARY KEY (`id`),
    UNIQUE KEY `uk_ml_models_name_version` (`model_name`, `model_version`),
    KEY `idx_ml_models_status` (`model_status`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='机器学习模型表';

-- ----------------------------
-- 40. platform_statistics 平台统计表
-- ----------------------------
CREATE TABLE IF NOT EXISTS `platform_statistics` (
    `id` BIGINT NOT NULL,
    `create_time` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `update_time` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    `stat_date` DATE NOT NULL,
    `total_users` INT DEFAULT 0,
    `active_users` INT DEFAULT 0,
    `new_users` INT DEFAULT 0,
    `total_dreams` INT DEFAULT 0,
    `new_dreams` INT DEFAULT 0,
    `total_shares` INT DEFAULT 0,
    `vip_users` INT DEFAULT 0,
    `revenue` DECIMAL(14,2) DEFAULT 0.00,
    `conversion_rate` DECIMAL(7,6) DEFAULT NULL,
    `retention_rate` DECIMAL(7,6) DEFAULT NULL,
    `avg_session_duration` INT DEFAULT 0,
    `delete_flag` TINYINT NOT NULL DEFAULT 0,
    PRIMARY KEY (`id`),
    UNIQUE KEY `uk_platform_statistics_stat_date` (`stat_date`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='平台统计表';

-- ----------------------------
-- 41. fact_user_behavior 用户行为事实表
-- ----------------------------
CREATE TABLE IF NOT EXISTS `fact_user_behavior` (
    `id` BIGINT NOT NULL,
    `create_time` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `update_time` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    `user_id` BIGINT NOT NULL,
    `behavior_type` VARCHAR(64) NOT NULL,
    `behavior_time` DATETIME NOT NULL,
    `session_id` VARCHAR(64) DEFAULT NULL,
    `page_path` VARCHAR(512) DEFAULT NULL,
    `stay_duration` INT DEFAULT 0,
    `device_type` VARCHAR(32) DEFAULT NULL,
    `os_type` VARCHAR(32) DEFAULT NULL,
    `app_version` VARCHAR(32) DEFAULT NULL,
    `delete_flag` TINYINT NOT NULL DEFAULT 0,
    PRIMARY KEY (`id`),
    KEY `idx_fact_user_behavior_user_id` (`user_id`),
    KEY `idx_fact_user_behavior_type` (`behavior_type`),
    KEY `idx_fact_user_behavior_time` (`behavior_time`),
    KEY `idx_fact_user_behavior_session` (`session_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='用户行为事实表';

-- ============================================================
-- 初始化数据
-- ============================================================

-- 超级管理员角色
-- permissions 同时放入：
-- 1) 代码中实际出现的 hasAuthority 标识
-- 2) ROLE_SUPER_ADMIN，用于 CurrentController 中 hasRole('SUPER_ADMIN')
-- 3) ROLE_MANAGER，方便 hasAnyRole('ADMIN','MANAGER') 类接口
INSERT INTO `admin_roles` (
    `id`, `role_name`, `role_code`, `description`, `permissions`,
    `is_system`, `sort_order`, `status`, `deleted`, `create_time`, `update_time`
)
VALUES (
    1,
    '超级管理员',
    'ADMIN',
    '系统内置超级管理员角色',
    JSON_ARRAY(
        'ROLE_SUPER_ADMIN',
        'ROLE_MANAGER',
        'ops:vip:manage',
        'user:normal:view',
        'user:normal:edit',
        'user:normal:delete',
        'system:sys:config',
        'dream:tag:manage',
        'dream:manage',
        'community:post',
        'category:manage',
        'ops:stats:view',
        'system:ai:config',
        'user:admin:view',
        'user:admin:add',
        'user:admin:edit',
        'system:user:delete',
        'system:user:add',
        'system:role:manage',
        'system:role:add',
        'system:role:edit',
        'system:role:delete',
        'system:role:view',
        'dream:record:view',
        'dream:record:edit',
        'dream:record:delete',
        'dream:category:manage',
        'community:comment',
        'community:report',
        'review:manage',
        'ai:model:manage'
    ),
    1,
    1,
    1,
    0,
    NOW(),
    NOW()
)
ON DUPLICATE KEY UPDATE
    `role_name` = VALUES(`role_name`),
    `permissions` = VALUES(`permissions`),
    `status` = 1,
    `deleted` = 0,
    `update_time` = NOW();

-- 普通管理员角色，便于后台分配
INSERT INTO `admin_roles` (
    `id`, `role_name`, `role_code`, `description`, `permissions`,
    `is_system`, `sort_order`, `status`, `deleted`, `create_time`, `update_time`
)
VALUES (
    2,
    '运营管理员',
    'MANAGER',
    '运营管理人员',
    JSON_ARRAY(
        'ROLE_MANAGER',
        'user:normal:view',
        'user:normal:edit',
        'dream:manage',
        'dream:tag:manage',
        'community:post',
        'category:manage',
        'ops:stats:view',
        'ops:vip:manage'
    ),
    0,
    2,
    1,
    0,
    NOW(),
    NOW()
)
ON DUPLICATE KEY UPDATE
    `role_name` = VALUES(`role_name`),
    `permissions` = VALUES(`permissions`),
    `update_time` = NOW();

-- 超级管理员账号
-- 密码明文：password
-- BCrypt: $2a$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi
INSERT INTO `admin_users` (
    `id`, `username`, `password`, `real_name`, `email`, `phone`,
    `role_id`, `status`, `login_fail_count`, `deleted`, `create_time`, `update_time`
)
VALUES (
    1,
    'admin',
    '$2a$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi',
    '超级管理员',
    NULL,
    NULL,
    1,
    1,
    0,
    0,
    NOW(),
    NOW()
)
ON DUPLICATE KEY UPDATE
    `real_name` = VALUES(`real_name`),
    `role_id` = 1,
    `status` = 1,
    `deleted` = 0,
    `update_time` = NOW();

-- 默认 AI 梦境解析配置
-- 如果希望完全依赖代码中的内存默认配置，可以删除这一段
INSERT INTO `ai_dream_configs` (
    `id`, `model_code`, `analysis_mode`, `analysis_depth`, `language_style`,
    `analysis_length`, `enable_emotion_analysis`, `enable_tag_generation`,
    `enable_suggestion`, `custom_prompt`, `is_active`, `delete_flag`,
    `create_time`, `update_time`
)
VALUES (
    1,
    'default',
    'comprehensive',
    'detailed',
    'friendly',
    'medium',
    1,
    1,
    1,
    '',
    1,
    0,
    NOW(),
    NOW()
)
ON DUPLICATE KEY UPDATE
    `analysis_mode` = VALUES(`analysis_mode`),
    `analysis_depth` = VALUES(`analysis_depth`),
    `language_style` = VALUES(`language_style`),
    `analysis_length` = VALUES(`analysis_length`),
    `is_active` = 1,
    `delete_flag` = 0,
    `update_time` = NOW();

SET FOREIGN_KEY_CHECKS = 1;
