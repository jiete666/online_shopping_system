CREATE TABLE `user` (
                        `id` INT PRIMARY KEY AUTO_INCREMENT COMMENT '用户ID',
                        `username` VARCHAR(50) NOT NULL UNIQUE COMMENT '用户名',
                        `password` VARCHAR(100) NOT NULL COMMENT '密码（建议加密存储）',
                        `email` VARCHAR(100) NOT NULL UNIQUE COMMENT '邮箱',
                        `phone` VARCHAR(20) COMMENT '手机号',
                        `role` TINYINT DEFAULT 0 COMMENT '角色：0-普通用户，1-管理员',
                        `create_time` DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
                        `update_time` DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='用户表';

CREATE TABLE `product` (
                           `id` INT PRIMARY KEY AUTO_INCREMENT COMMENT '商品ID',
                           `name` VARCHAR(100) NOT NULL COMMENT '商品名称',
                           `price` DECIMAL(10,2) NOT NULL COMMENT '商品价格',
                           `stock` INT NOT NULL DEFAULT 0 COMMENT '库存数量',
                           `category_id` INT COMMENT '分类ID（关联category表）',
                           `description` TEXT COMMENT '商品描述',
                           `image_url` VARCHAR(255) COMMENT '商品图片URL',
                           `status` TINYINT DEFAULT 1 COMMENT '状态：1-在售，0-下架',
                           `create_time` DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
                           `update_time` DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
                           FOREIGN KEY (`category_id`) REFERENCES `category`(`id`) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='商品表';

CREATE TABLE `category` (
                            `id` INT PRIMARY KEY AUTO_INCREMENT COMMENT '分类ID',
                            `name` VARCHAR(50) NOT NULL COMMENT '分类名称',
                            `parent_id` INT DEFAULT 0 COMMENT '父分类ID（0表示一级分类）',
                            `sort_order` INT DEFAULT 0 COMMENT '排序优先级',
                            `create_time` DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='商品分类表';

CREATE TABLE `order` (
                         `id` VARCHAR(50) PRIMARY KEY COMMENT '订单号（建议用时间+随机数生成，如202510230001）',
                         `user_id` INT NOT NULL COMMENT '用户ID',
                         `total_amount` DECIMAL(10,2) NOT NULL COMMENT '订单总金额',
                         `status` TINYINT DEFAULT 0 COMMENT '订单状态：0-待支付，1-已支付，2-已发货，3-已完成，4-已取消',
                         `address` VARCHAR(255) NOT NULL COMMENT '收货地址',
                         `phone` VARCHAR(20) NOT NULL COMMENT '收货人手机号',
                         `receiver` VARCHAR(50) NOT NULL COMMENT '收货人',
                         `payment_time` DATETIME COMMENT '支付时间',
                         `create_time` DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
                         `update_time` DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
                         FOREIGN KEY (`user_id`) REFERENCES `user`(`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='订单表';

CREATE TABLE `order_item` (
                              `id` INT PRIMARY KEY AUTO_INCREMENT COMMENT '主键ID',
                              `order_id` VARCHAR(50) NOT NULL COMMENT '订单号',
                              `product_id` INT NOT NULL COMMENT '商品ID',
                              `quantity` INT NOT NULL COMMENT '购买数量',
                              `price` DECIMAL(10,2) NOT NULL COMMENT '商品单价（下单时的价格，避免后续商品价格变动影响订单）',
                              FOREIGN KEY (`order_id`) REFERENCES `order`(`id`) ON DELETE CASCADE,
                              FOREIGN KEY (`product_id`) REFERENCES `product`(`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='订单商品关联表';

CREATE TABLE `cart` (
                        `id` INT PRIMARY KEY AUTO_INCREMENT COMMENT '主键ID',
                        `user_id` INT NOT NULL COMMENT '用户ID',
                        `product_id` INT NOT NULL COMMENT '商品ID',
                        `quantity` INT NOT NULL DEFAULT 1 COMMENT '商品数量',
                        `create_time` DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
                        `update_time` DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
                        UNIQUE KEY `idx_user_product` (`user_id`,`product_id`),
                        FOREIGN KEY (`user_id`) REFERENCES `user`(`id`) ON DELETE CASCADE,
                        FOREIGN KEY (`product_id`) REFERENCES `product`(`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='购物车表';