-- 菜谱分享系统数据库表结构

-- 创建数据库
CREATE DATABASE IF NOT EXISTS recipe_db CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE recipe_db;

-- 用户表
CREATE TABLE users (
    id INT PRIMARY KEY AUTO_INCREMENT,
    username VARCHAR(50) UNIQUE NOT NULL COMMENT '用户名',
    password VARCHAR(255) NOT NULL COMMENT '密码(加密)',
    email VARCHAR(100) UNIQUE NOT NULL COMMENT '邮箱',
    nickname VARCHAR(50) COMMENT '昵称',
    avatar VARCHAR(255) COMMENT '头像URL',
    phone VARCHAR(20) COMMENT '手机号',
    gender TINYINT DEFAULT 0 COMMENT '性别: 0-保密, 1-男, 2-女',
    birthday DATE COMMENT '生日',
    bio TEXT COMMENT '个人简介',
    create_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    update_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间'
) COMMENT '用户表';

-- 菜谱表
CREATE TABLE recipes (
    id INT PRIMARY KEY AUTO_INCREMENT,
    title VARCHAR(100) NOT NULL COMMENT '菜谱标题',
    description TEXT COMMENT '菜谱描述',
    cover_image VARCHAR(255) COMMENT '封面图片URL',
    user_id INT NOT NULL COMMENT '发布者ID',
    category VARCHAR(50) COMMENT '分类',
    difficulty TINYINT DEFAULT 1 COMMENT '难度: 1-简单, 2-中等, 3-困难',
    cook_time INT COMMENT '烹饪时间(分钟)',
    servings INT DEFAULT 1 COMMENT '份数',
    ingredients TEXT COMMENT '食材(JSON格式)',
    steps TEXT COMMENT '制作步骤(JSON格式)',
    tips TEXT COMMENT '小贴士',
    status TINYINT DEFAULT 1 COMMENT '状态: 0-草稿, 1-发布, 2-下架',
    view_count INT DEFAULT 0 COMMENT '浏览次数',
    like_count INT DEFAULT 0 COMMENT '点赞次数',
    create_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    update_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
    FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE
) COMMENT '菜谱表';

-- 插入管理员用户
INSERT INTO users (username, password, email, nickname)
VALUES ('admin', 'e10adc3949ba59abbe56e057f20f883e', 'admin@example.com', '管理员');

-- 插入测试菜谱数据
INSERT INTO recipes (title, description, user_id, category, difficulty, cook_time, servings, ingredients, steps)
VALUES
('宫保鸡丁', '经典川菜，酸甜可口，营养丰富', 1, '川菜', 2, 30, 2,
 '[{"name":"鸡胸肉","amount":"300g"},{"name":"花生米","amount":"50g"},{"name":"干辣椒","amount":"10个"}]',
 '[{"step":"鸡胸肉切丁，用料酒生抽腌制","time":"15分钟"},{"step":"调制宫保汁","time":"5分钟"},{"step":"爆炒鸡丁至变色","time":"5分钟"},{"step":"加入花生米和调料炒匀","time":"5分钟"}]'),
('西红柿炒鸡蛋', '家常菜，简单易学，营养丰富', 1, '家常菜', 1, 15, 2,
 '[{"name":"西红柿","amount":"2个"},{"name":"鸡蛋","amount":"3个"},{"name":"葱","amount":"1根"}]',
 '[{"step":"鸡蛋打散炒熟盛起","time":"3分钟"},{"step":"炒西红柿出汁","time":"5分钟"},{"step":"加入鸡蛋炒匀调味","time":"2分钟"}]');