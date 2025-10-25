package bkj.bean.controller;

import bkj.bean.dao.UserDAO;
import bkj.bean.model.User;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;
import java.sql.SQLException;

/**
 * 登录控制器 (Controller)
 * 负责处理用户登录请求，验证身份，管理 Session，并重定向到相应页面。
 * URL 映射: /login
 */
@WebServlet("/login")
public class LoginServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private final UserDAO userDAO = new UserDAO();

    /**
     * 处理 GET 请求，通常用于跳转到登录页面
     */
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        // 直接转发到登录JSP页面
        request.getRequestDispatcher("/login.jsp").forward(request, response);
    }

    /**
     * 处理 POST 请求，用于提交登录表单
     */
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        // 设置请求编码，防止中文乱码 (POST 请求必需)
        request.setCharacterEncoding("UTF-8");

        String username = request.getParameter("username");
        String password = request.getParameter("password");
        String destination = request.getParameter("destination"); // 区分前台/后台登录

        if (username == null || username.isEmpty() || password == null || password.isEmpty()) {
            request.setAttribute("errorMessage", "用户名和密码不能为空！");
            request.getRequestDispatcher("/login.jsp").forward(request, response);
            return;
        }

        // 1. 先检查用户名是否存在
        try {
            if (!userDAO.isUsernameExists(username)) {
                // 用户名不存在
                request.setAttribute("errorMessage", "用户名不存在！");
                request.getRequestDispatcher("/login.jsp").forward(request, response);
                return;
            }
            
            // 2. 用户名存在，查询用户信息并验证密码
            User user = userDAO.findByUsernameAndPassword(username, password);
            
            if (user != null) {
                // 登录成功
                HttpSession session = request.getSession();
                session.setAttribute("currentUser", user); // 将用户对象存入 Session

                // 检查角色和目标
                if (user.getRole() == 1) { // 管理员
                    if ("admin".equals(destination)) {
                        // 后台管理员登录成功，重定向到后台首页
                        response.sendRedirect(request.getContextPath() + "/admin/dashboard.jsp");
                    } else {
                        // 管理员尝试登录前台，也可以让他登录，但通常会重定向到前台首页
                        response.sendRedirect(request.getContextPath() + "/index.jsp");
                    }
                } else { // 普通用户 (role = 0)
                    // 前台用户登录成功，重定向到前台首页
                    response.sendRedirect(request.getContextPath() + "/index.jsp");
                }
            } else {
                // 用户名存在但密码错误
                request.setAttribute("errorMessage", "密码错误！");
                // 重新转发到登录页面，并保留错误信息
                request.getRequestDispatcher("/login.jsp").forward(request, response);
            }
        } catch (SQLException e) {
            throw new RuntimeException(e);
        }
    }
}
