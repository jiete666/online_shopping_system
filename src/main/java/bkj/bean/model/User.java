package bkj.bean.model;

import java.io.Serializable;
import java.sql.Timestamp;

/**
 * User Model (JavaBean)
 * 对应数据库中的 user 表
 * (负责人: 杨哲)
 */
public class User implements Serializable {
    private static final long serialVersionUID = 1L;

    private int id;
    private String username;
    private String password; // 注意：实际应用中不应在Bean中传来传去
    private String email;
    private String phone;
    private int role;
    private Timestamp createTime;
    private Timestamp updateTime;
    // 必须有无参构造函数
    public User() {
    }

    // Getters and Setters
    public int getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
    }

    public String getUsername() {
        return username;
    }

    public void setUsername(String username) {
        this.username = username;
    }

    public String getPassword() {
        return password;
    }

    public void setPassword(String password) {
        this.password = password;
    }

    public String getEmail() {
        return email;
    }

    public void setEmail(String email) {
        this.email = email;
    }

    public String getPhone() {
        return phone;
    }

    public void setPhone(String phone) {
        this.phone = phone;
    }

    public int getRole() {
        return role;
    }

    public void setRole(int role) {
        this.role = role;
    }

    public Timestamp getCreateTime() {
        return createTime;
    }

    public void setCreateTime(Timestamp createTime) {
        this.createTime = createTime;
    }

    public Timestamp getUpdateTime() {
        return updateTime;
    }

    public void setUpdateTime(Timestamp updateTime) {
        this.updateTime = updateTime;
    }
    
    /**
     * 判断用户是否为管理员
     * @return 如果是管理员返回true，否则返回false
     */
    public boolean isAdmin() {
        return this.role == 1;
    }
}