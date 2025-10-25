package bkj.bean.controller;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;

/**
 * 退出登录控制器 (Controller)
 * 负责处理用户退出登录请求，清理Session，并重定向到登录页面
 * URL 映射: /logout
 */
@WebServlet("/logout")
public class LogoutServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    /**
     * 处理 GET 请求，用于退出登录
     */
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        // 获取当前Session
        HttpSession session = request.getSession(false);
        
        // 如果Session存在，则移除用户信息
        if (session != null) {
            session.removeAttribute("currentUser");
            session.invalidate(); // 使整个Session失效
        }
        
        // 重定向到登录页面
        response.sendRedirect(request.getContextPath() + "/login.jsp");
    }

    /**
     * 处理 POST 请求，用于退出登录
     */
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        // 调用doGet方法处理
        doGet(request, response);
    }
}