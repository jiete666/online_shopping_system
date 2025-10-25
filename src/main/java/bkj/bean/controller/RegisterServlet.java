package bkj.bean.controller;

import bkj.bean.dao.UserDAO;
import bkj.bean.model.User;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.sql.SQLException;
import java.sql.Timestamp;

/**
 * 注册控制器 (Controller)
 * 负责处理用户注册请求，验证表单数据，调用DAO进行数据持久化
 * URL 映射: /register
 */
@WebServlet("/register")
public class RegisterServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private final UserDAO userDAO = new UserDAO();

    /**
     * 处理 GET 请求，跳转到注册页面
     */
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        // 直接转发到注册JSP页面
        request.getRequestDispatcher("register.jsp").forward(request, response);
    }

    /**
     * 处理 POST 请求，用于提交注册表单
     */
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        // 设置请求编码，防止中文乱码
        request.setCharacterEncoding("UTF-8");

        // 获取表单数据
        String username = request.getParameter("username");
        String password = request.getParameter("password");
        String confirmPassword = request.getParameter("confirmPassword");
        String email = request.getParameter("email");
        String phone = request.getParameter("phone");

        // 表单验证
        if (username == null || username.trim().isEmpty() || 
            password == null || password.trim().isEmpty() ||
            email == null || email.trim().isEmpty()) {
            request.setAttribute("registerError", "用户名、密码和邮箱不能为空！");
            request.getRequestDispatcher("register.jsp").forward(request, response);
            return;
        }

        // 验证密码一致性
        if (!password.equals(confirmPassword)) {
            request.setAttribute("registerError", "两次输入的密码不一致！");
            request.getRequestDispatcher("register.jsp").forward(request, response);
            return;
        }

        // 验证用户名长度
        if (username.length() < 3 || username.length() > 20) {
            request.setAttribute("registerError", "用户名长度应在3-20个字符之间！");
            request.getRequestDispatcher("register.jsp").forward(request, response);
            return;
        }
        
        // 验证邮箱格式
        if (!email.matches("^[\\w-\\.]+@([\\w-]+\\.)+[\\w-]{2,4}$")) {
            request.setAttribute("registerError", "邮箱格式不正确！");
            request.getRequestDispatcher("register.jsp").forward(request, response);
            return;
        }
        
        // 验证手机号格式（可选）
        if (phone != null && !phone.trim().isEmpty() && !phone.matches("^1[3-9]\\d{9}$")) {
            request.setAttribute("registerError", "手机号格式不正确！");
            request.getRequestDispatcher("register.jsp").forward(request, response);
            return;
        }

        try {
            // 检查用户名是否已存在
            if (userDAO.isUsernameExists(username)) {
                request.setAttribute("registerError", "用户名已存在，请选择其他用户名！");
                request.getRequestDispatcher("register.jsp").forward(request, response);
                return;
            }

            // 创建用户对象
            User user = new User();
            user.setUsername(username);
            user.setPassword(password); // 注意：实际项目中应加密存储密码
            user.setEmail(email);
            user.setPhone(phone);
            user.setRole(0); // 0表示普通用户

            // 调用DAO进行注册
            if (userDAO.register(user)) {
                // 注册成功，跳转到登录页面并显示成功信息
                request.setAttribute("registerSuccess", "注册成功，请登录！");
                // 由于使用redirect，需要将成功消息保存到session中
                request.getSession().setAttribute("registerSuccess", "注册成功，请登录！");
                response.sendRedirect(request.getContextPath() + "/login.jsp");
            } else {
                // 注册失败
                request.setAttribute("registerError", "注册失败，请稍后重试！");
                request.getRequestDispatcher("register.jsp").forward(request, response);
            }
        } catch (SQLException e) {
            e.printStackTrace();
            request.setAttribute("registerError", "数据库错误，请稍后重试！详细信息：" + e.getMessage());
            request.getRequestDispatcher("register.jsp").forward(request, response);
        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("registerError", "系统错误，请稍后重试！");
            request.getRequestDispatcher("register.jsp").forward(request, response);
        }
    }
}