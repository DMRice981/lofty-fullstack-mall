-- =====================================================
-- Aran Shop 数据库初始化脚本
-- 包括：创建数据库、表结构、测试数据
-- =====================================================

-- 创建数据库
CREATE DATABASE IF NOT EXISTS shop_mall DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

USE shop_mall;

-- =====================================================
-- 1. 用户表
-- =====================================================
CREATE TABLE IF NOT EXISTS user (
    id INT PRIMARY KEY AUTO_INCREMENT COMMENT '用户ID',
    username VARCHAR(50) NOT NULL UNIQUE COMMENT '用户名',
    password VARCHAR(100) NOT NULL COMMENT '密码',
    phone VARCHAR(20) COMMENT '手机号',
    email VARCHAR(100) COMMENT '邮箱',
    avatar VARCHAR(255) COMMENT '头像',
    status INT DEFAULT 1 COMMENT '状态：1正常 0禁用',
    is_delete INT DEFAULT 0 COMMENT '删除标记：0未删除 1已删除',
    create_time DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    update_time DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='用户表';

-- =====================================================
-- 2. 商家表
-- =====================================================
CREATE TABLE IF NOT EXISTS seller (
    id INT PRIMARY KEY AUTO_INCREMENT COMMENT '商家ID',
    username VARCHAR(50) NOT NULL UNIQUE COMMENT '用户名',
    password VARCHAR(100) NOT NULL COMMENT '密码',
    shop_name VARCHAR(100) COMMENT '店铺名称',
    phone VARCHAR(20) COMMENT '手机号',
    create_time DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='商家表';

-- =====================================================
-- 3. 管理员表
-- =====================================================
CREATE TABLE IF NOT EXISTS admin (
    id INT PRIMARY KEY AUTO_INCREMENT COMMENT '管理员ID',
    admin_name VARCHAR(50) NOT NULL UNIQUE COMMENT '管理员用户名',
    password VARCHAR(100) NOT NULL COMMENT '密码',
    nickname VARCHAR(50) COMMENT '昵称',
    status INT DEFAULT 1 COMMENT '状态：1正常 0禁用',
    create_time DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='管理员表';

-- =====================================================
-- 4. 分类表
-- =====================================================
CREATE TABLE IF NOT EXISTS category (
    id INT PRIMARY KEY AUTO_INCREMENT COMMENT '分类ID',
    name VARCHAR(50) NOT NULL COMMENT '分类名称',
    pid INT DEFAULT 0 COMMENT '父级分类ID：0表示顶级分类',
    sort INT DEFAULT 0 COMMENT '排序值',
    is_delete INT DEFAULT 0 COMMENT '删除标记：0未删除 1已删除',
    create_time DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='分类表';

-- =====================================================
-- 5. 商品表
-- =====================================================
CREATE TABLE IF NOT EXISTS goods (
    id INT PRIMARY KEY AUTO_INCREMENT COMMENT '商品ID',
    category_id INT COMMENT '分类ID',
    goods_name VARCHAR(100) NOT NULL COMMENT '商品名称',
    goods_img VARCHAR(255) COMMENT '商品主图',
    price DECIMAL(10,2) COMMENT '售价',
    market_price DECIMAL(10,2) COMMENT '市场价',
    stock INT DEFAULT 0 COMMENT '库存',
    sales INT DEFAULT 0 COMMENT '销量',
    goods_desc TEXT COMMENT '商品描述',
    status INT DEFAULT 1 COMMENT '状态：1上架 0下架',
    is_delete INT DEFAULT 0 COMMENT '删除标记：0未删除 1已删除',
    create_time DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    update_time DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
    seller_id INT COMMENT '商家ID'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='商品表';

-- =====================================================
-- 6. 商品图片表
-- =====================================================
CREATE TABLE IF NOT EXISTS goods_img (
    id INT PRIMARY KEY AUTO_INCREMENT COMMENT '图片ID',
    goods_id INT COMMENT '商品ID',
    img_url VARCHAR(255) COMMENT '图片URL',
    sort INT DEFAULT 0 COMMENT '排序值',
    create_time DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='商品图片表';

-- =====================================================
-- 7. 购物车表
-- =====================================================
CREATE TABLE IF NOT EXISTS cart (
    id INT PRIMARY KEY AUTO_INCREMENT COMMENT '购物车ID',
    user_id INT COMMENT '用户ID',
    goods_id INT COMMENT '商品ID',
    num INT DEFAULT 1 COMMENT '购买数量',
    create_time DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    update_time DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='购物车表';

-- =====================================================
-- 8. 订单表
-- =====================================================
CREATE TABLE IF NOT EXISTS `order` (
    id INT PRIMARY KEY AUTO_INCREMENT COMMENT '订单ID',
    order_no VARCHAR(50) UNIQUE COMMENT '订单号',
    user_id INT COMMENT '用户ID',
    address_id INT COMMENT '收货地址ID',
    total_price DECIMAL(10,2) COMMENT '总价',
    pay_price DECIMAL(10,2) COMMENT '实付金额',
    pay_status INT DEFAULT 0 COMMENT '支付状态：0未支付 1已支付',
    order_status INT DEFAULT 0 COMMENT '订单状态：0待付款 1待发货 2已发货 3已完成 4已取消',
    pay_time DATETIME COMMENT '支付时间',
    send_time DATETIME COMMENT '发货时间',
    confirm_time DATETIME COMMENT '确认收货时间',
    create_time DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='订单表';

-- =====================================================
-- 9. 订单项表
-- =====================================================
CREATE TABLE IF NOT EXISTS order_item (
    id INT PRIMARY KEY AUTO_INCREMENT COMMENT '订单项ID',
    order_no VARCHAR(50) COMMENT '订单号',
    goods_id INT COMMENT '商品ID',
    goods_name VARCHAR(100) COMMENT '商品名称',
    goods_img VARCHAR(255) COMMENT '商品图片',
    price DECIMAL(10,2) COMMENT '商品单价',
    num INT COMMENT '购买数量',
    create_time DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='订单项表';

-- =====================================================
-- 10. 用户地址表
-- =====================================================
CREATE TABLE IF NOT EXISTS user_address (
    id INT PRIMARY KEY AUTO_INCREMENT COMMENT '地址ID',
    user_id INT COMMENT '用户ID',
    name VARCHAR(50) COMMENT '收货人姓名',
    phone VARCHAR(20) COMMENT '联系电话',
    province VARCHAR(50) COMMENT '省份',
    city VARCHAR(50) COMMENT '城市',
    district VARCHAR(50) COMMENT '区县',
    detail VARCHAR(255) COMMENT '详细地址',
    is_default INT DEFAULT 0 COMMENT '是否默认：0否 1是',
    create_time DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='用户地址表';

-- =====================================================
-- 11. 商品评论表
-- =====================================================
CREATE TABLE IF NOT EXISTS goods_comment (
    id INT PRIMARY KEY AUTO_INCREMENT COMMENT '评论ID',
    goods_id INT COMMENT '商品ID',
    user_id INT COMMENT '用户ID',
    order_no VARCHAR(50) COMMENT '订单号',
    score INT COMMENT '评分：1-5星',
    content TEXT COMMENT '评论内容',
    comment_img VARCHAR(255) COMMENT '评论图片',
    create_time DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='商品评论表';

-- =====================================================
-- 12. 轮播图表
-- =====================================================
CREATE TABLE IF NOT EXISTS banner (
    id INT PRIMARY KEY AUTO_INCREMENT COMMENT '轮播图ID',
    img_url VARCHAR(255) COMMENT '图片URL',
    link_url VARCHAR(255) COMMENT '跳转链接',
    sort INT DEFAULT 0 COMMENT '排序值',
    status INT DEFAULT 1 COMMENT '状态：1显示 0隐藏',
    create_time DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='轮播图表';

-- =====================================================
-- 13. 售后表
-- =====================================================
CREATE TABLE IF NOT EXISTS after_sale (
    id INT PRIMARY KEY AUTO_INCREMENT COMMENT '售后ID',
    order_id INT COMMENT '订单ID',
    order_no VARCHAR(50) COMMENT '订单号',
    user_id INT COMMENT '用户ID',
    seller_id INT COMMENT '商家ID',
    goods_id INT COMMENT '商品ID',
    reason TEXT COMMENT '售后原因',
    status INT DEFAULT 0 COMMENT '处理状态：0待处理 1已处理',
    create_time DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='售后表';

-- =====================================================
-- 插入测试数据
-- =====================================================

-- 测试管理员
INSERT INTO admin (admin_name, password, nickname) VALUES 
('admin', '123456', '超级管理员');

-- 测试商家
INSERT INTO seller (username, password, shop_name, phone) VALUES 
('seller1', '123456', '测试店铺', '13800138001');

-- 测试用户
INSERT INTO user (username, password, phone, email) VALUES 
('user1', '123456', '13800138000', 'user1@example.com');

-- 测试分类
INSERT INTO category (name, pid, sort) VALUES 
('电子产品', 0, 1),
('服装', 0, 2),
('食品', 0, 3),
('家居', 0, 4);

-- 测试商品
INSERT INTO goods (category_id, goods_name, goods_img, price, market_price, stock, sales, goods_desc, seller_id) VALUES 
(1, '智能手机', 'https://picsum.photos/400/400?1', 2999.00, 3999.00, 100, 0, '高性能智能手机，骁龙888处理器，5G全网通', 1),
(2, '时尚T恤', 'https://picsum.photos/400/400?2', 99.00, 199.00, 200, 0, '舒适透气，100%纯棉材质', 1),
(3, '进口零食', 'https://picsum.photos/400/400?3', 59.00, 99.00, 150, 0, '美味进口零食，健康美味', 1),
(4, '家用台灯', 'https://picsum.photos/400/400?4', 129.00, 199.00, 80, 0, '护眼LED台灯，三档调光', 1);

-- 测试轮播图
INSERT INTO banner (img_url, link_url, sort) VALUES 
('https://picsum.photos/1200/400?1', '/', 1),
('https://picsum.photos/1200/400?2', '/', 2);

-- 测试收货地址
INSERT INTO user_address (user_id, name, phone, province, city, district, detail, is_default) VALUES 
(1, '张三', '13800138000', '广东省', '深圳市', '南山区', '科技园1号', 1);

-- =====================================================
-- 数据库初始化完成
-- =====================================================
SELECT '数据库初始化完成！' AS message;
