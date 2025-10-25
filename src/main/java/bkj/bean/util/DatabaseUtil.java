package bkj.bean.util;

import com.alibaba.druid.pool.DruidDataSourceFactory;
import javax.sql.DataSource;
import java.io.InputStream;
import java.sql.Connection;
import java.sql.SQLException;
import java.sql.Statement;
import java.util.Properties;

/**
 * 数据库连接池工具类 (使用 Druid)
 * 负责读取配置文件、初始化连接池并提供连接
 */
public class DatabaseUtil {

    private static DataSource dataSource;

    // 静态代码块，在类加载时初始化连接池
    static {
        try {
            // 1. 加载配置文件
            Properties props = new Properties();
            // 注意：配置文件应放在 src/main/resources 目录下
            InputStream is = DatabaseUtil.class.getClassLoader().getResourceAsStream("db.properties");
            if (is == null) {
                throw new RuntimeException("找不到 db.properties 配置文件");
            }
            props.load(is);

            // 2. 使用 DruidDataSourceFactory 创建连接池
            dataSource = DruidDataSourceFactory.createDataSource(props);
            
            // 3. 初始化表结构
            initializeDatabase();
            
            System.out.println("数据库连接池初始化成功！");

        } catch (Exception e) {
            e.printStackTrace();
            throw new RuntimeException("初始化 Druid 连接池失败", e);
        }
    }

    /**
     * 从连接池获取一个数据库连接
     * @return Connection 数据库连接
     * @throws SQLException
     */
    public static Connection getConnection() throws SQLException {
        return dataSource.getConnection();
    }
    
    /**
     * 初始化数据库表结构
     */
    private static void initializeDatabase() {
        Connection conn = null;
        Statement stmt = null;
        
        try {
            conn = getConnection();
            stmt = conn.createStatement();
            
            // 创建用户表（如果不存在）
            String createUserTable = "CREATE TABLE IF NOT EXISTS `user` (" +
                    "`id` INT PRIMARY KEY AUTO_INCREMENT COMMENT '用户ID'," +
                    "`username` VARCHAR(50) NOT NULL UNIQUE COMMENT '用户名'," +
                    "`password` VARCHAR(100) NOT NULL COMMENT '密码'," +
                    "`email` VARCHAR(100) NOT NULL UNIQUE COMMENT '邮箱'," +
                    "`phone` VARCHAR(20) COMMENT '手机号'," +
                    "`role` TINYINT DEFAULT 0 COMMENT '角色：0-普通用户，1-管理员'," +
                    "`create_time` DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间'," +
                    "`update_time` DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间'" +
                    ") ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='用户表';";
            
            stmt.executeUpdate(createUserTable);
            System.out.println("用户表初始化完成");
            
            // 如果表已存在，确保update_time字段存在
            try {
                stmt.executeUpdate("ALTER TABLE `user` ADD COLUMN IF NOT EXISTS `update_time` DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间'");
                System.out.println("用户表字段更新完成");
            } catch (SQLException e) {
                System.err.println("表字段更新时出现警告: " + e.getMessage());
                // 忽略错误继续执行，因为update_time字段可能已存在
            }
            
        } catch (SQLException e) {
            e.printStackTrace();
            System.err.println("数据库表初始化失败: " + e.getMessage());
        } finally {
            // 关闭资源
            try {
                if (stmt != null) stmt.close();
                if (conn != null) conn.close();
            } catch (SQLException e) {
                e.printStackTrace();
            }
        }
    }

    /**
     * 关闭数据库资源
     */
    public static void close(AutoCloseable... resources) {
        for (AutoCloseable resource : resources) {
            if (resource != null) {
                try {
                    resource.close();
                } catch (Exception e) {
                    e.printStackTrace();
                }
            }
        }
    }
}

/*
--- db.properties 配置文件内容 (应放在 src/main/resources/db.properties) ---

driverClassName=com.mysql.cj.jdbc.Driver
url=jdbc:mysql://localhost:3306/javaweb_shopping_db?useSSL=false&serverTimezone=UTC&characterEncoding=utf8
username=root
password=你的数据库密码

# Druid 配置
initialSize=5
minIdle=5
maxActive=20
maxWait=60000
timeBetweenEvictionRunsMillis=60000
minEvictableIdleTimeMillis=300000
validationQuery=SELECT 1
testWhileIdle=true
testOnBorrow=false
testOnReturn=false
*/
