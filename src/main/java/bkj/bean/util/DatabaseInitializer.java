package bkj.bean.util;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.Statement;

/**
 * 数据库初始化工具类
 * 用于创建数据库和表结构
 */
public class DatabaseInitializer {

    public static void main(String[] args) {
        String url = "jdbc:mysql://localhost:3306/online_shopping_db?useSSL=false&serverTimezone=UTC&characterEncoding=utf8";
        String user = "root";
        String password = "1234";
        
        try {
            // 加载驱动
            Class.forName("com.mysql.cj.jdbc.Driver");
            System.out.println("驱动加载成功");
            
            // 先创建数据库（如果不存在）
            Connection rootConn = DriverManager.getConnection("jdbc:mysql://localhost:3306/?useSSL=false&serverTimezone=UTC", user, password);
            Statement rootStmt = rootConn.createStatement();
            rootStmt.executeUpdate("CREATE DATABASE IF NOT EXISTS online_shopping_db CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci");
            System.out.println("数据库创建/检查完成");
            rootStmt.close();
            rootConn.close();
            
            // 连接到数据库并创建表
            Connection conn = DriverManager.getConnection(url, user, password);
            Statement stmt = conn.createStatement();
            
            // 创建用户表
            String createUserTable = "CREATE TABLE IF NOT EXISTS `user` (" +
                    "`id` INT PRIMARY KEY AUTO_INCREMENT COMMENT '用户ID'," +
                    "`username` VARCHAR(50) NOT NULL UNIQUE COMMENT '用户名'," +
                    "`password` VARCHAR(100) NOT NULL COMMENT '密码'," +
                    "`email` VARCHAR(100) NOT NULL UNIQUE COMMENT '邮箱'," +
                    "`phone` VARCHAR(20) COMMENT '手机号'," +
                    "`role` TINYINT DEFAULT 0 COMMENT '角色：0-普通用户，1-管理员'," +
                    "`create_time` DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间'," +
                    "`update_time` DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间'" +
                    ") ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='用户表'";
            
            stmt.executeUpdate(createUserTable);
            System.out.println("用户表创建完成");
            
            stmt.close();
            conn.close();
            System.out.println("数据库初始化成功！");
            
        } catch (Exception e) {
            e.printStackTrace();
            System.out.println("数据库初始化失败: " + e.getMessage());
        }
    }
}