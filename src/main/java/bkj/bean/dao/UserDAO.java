package bkj.bean.dao;

import bkj.bean.model.User;
import bkj.bean.util.DatabaseUtil;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Timestamp;

/**
 * 用户数据访问对象 (DAO)
 * 负责 t_user 表的所有数据库操作
 */
public class UserDAO {

    /**
     * 根据用户名和密码查找用户 (用于登录验证)
     *
     * @param username 用户名
     * @param password 密码 (注意：实际项目中密码应加密后比对)
     * @return 匹配的用户对象，如果未找到或密码不匹配则返回 null
     */
    public User findByUsernameAndPassword(String username, String password) throws SQLException {
        Connection conn = null;
        PreparedStatement ps = null;
        ResultSet rs = null;
        User user = null;

        String sql = "SELECT id, username, password, email, phone, role, create_time, update_time " +
                "FROM user WHERE username = ? AND password = ?";

        try {
            conn = DatabaseUtil.getConnection();
            ps = conn.prepareStatement(sql);
            ps.setString(1, username);
            ps.setString(2, password); // 示例：直接比对明文密码

            rs = ps.executeQuery();

            if (rs.next()) {
                user = new User();
                user.setId(rs.getInt("id"));
                user.setUsername(rs.getString("username"));
                user.setPassword(rs.getString("password"));
                user.setEmail(rs.getString("email"));
                user.setPhone(rs.getString("phone"));
                user.setRole(rs.getInt("role"));
                user.setCreateTime(rs.getTimestamp("create_time"));
                user.setUpdateTime(rs.getTimestamp("update_time"));
            }
        } catch (SQLException e) {
            e.printStackTrace();
            System.err.println("用户登录查询失败！");
            throw e;
        } finally {
            // 释放资源
            try {
                if (rs != null) rs.close();
                if (ps != null) ps.close();
                if (conn != null) conn.close();
            } catch (SQLException e) {
                e.printStackTrace();
            }
        }
        return user;
    }

    /**
     * 检查用户名是否已存在
     * 
     * @param username 用户名
     * @return 如果存在返回true，否则返回false
     */
    public boolean isUsernameExists(String username) throws SQLException {
        Connection conn = null;
        PreparedStatement ps = null;
        ResultSet rs = null;
        
        String sql = "SELECT COUNT(*) FROM user WHERE username = ?";
        
        try {
            conn = DatabaseUtil.getConnection();
            ps = conn.prepareStatement(sql);
            ps.setString(1, username);
            
            rs = ps.executeQuery();
            if (rs.next()) {
                return rs.getInt(1) > 0;
            }
        } catch (SQLException e) {
            e.printStackTrace();
            System.err.println("检查用户名是否存在失败！");
            throw e;
        } finally {
            // 释放资源
            try {
                if (rs != null) rs.close();
                if (ps != null) ps.close();
                if (conn != null) conn.close();
            } catch (SQLException e) {
                e.printStackTrace();
            }
        }
        return false;
    }

    /**
     * 用户注册
     * 
     * @param user 用户对象
     * @return 注册成功返回true，否则返回false
     */
    public boolean register(User user) throws SQLException {
        Connection conn = null;
        PreparedStatement ps = null;
        
        String sql = "INSERT INTO user (username, password, email, phone, role) " +
                     "VALUES (?, ?, ?, ?, ?)";
        
        try {
            conn = DatabaseUtil.getConnection();
            ps = conn.prepareStatement(sql);
            ps.setString(1, user.getUsername());
            ps.setString(2, user.getPassword()); // 注意：实际项目中应加密存储密码
            ps.setString(3, user.getEmail());
            ps.setString(4, user.getPhone() != null ? user.getPhone() : "");
            ps.setInt(5, user.getRole()); // 默认为普通用户角色
            
            int rowsInserted = ps.executeUpdate();
            return rowsInserted > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            System.err.println("用户注册失败！");
            throw e;
        } finally {
            // 释放资源
            try {
                if (ps != null) ps.close();
                if (conn != null) conn.close();
            } catch (SQLException e) {
                e.printStackTrace();
            }
        }
    }
}
