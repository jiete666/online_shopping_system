<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>登录 - 在线购物系统</title>
    <!-- 引入 Bootstrap (前端框架) -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        body {
            display: flex;
            align-items: center;
            justify-content: center;
            height: 100vh;
            background-color: #f8f9fa;
        }
        .login-card {
            width: 100%;
            max-width: 400px;
            padding: 2rem;
            border: none;
            border-radius: 0.5rem;
            box-shadow: 0 4px 12px rgba(0,0,0,0.05);
        }
    </style>
</head>
<body>

<div class="card login-card">
    <div class="card-body">
        <h3 class="card-title text-center mb-4">系统登录</h3>

        <!-- 登录表单 -->
        <form action="${pageContext.request.contextPath}/login" method="POST">
            <div class="mb-3">
                <label for="username" class="form-label">用户名</label>
                <input type="text" class="form-control" id="username" name="username" required>
            </div>
            <div class="mb-3">
                <label for="password" class="form-label">密码</label>
                <input type="password" class="form-control" id="password" name="password" required>
            </div>

            <!-- 显示登录错误信息 -->
            <c:if test="${not empty errorMessage}">
                <div class="alert alert-danger" role="alert">
                        ${errorMessage}
                </div>
            </c:if>

            <div class="d-grid">
                <button type="submit" class="btn btn-primary btn-lg">登 录</button>
            </div>

            <div class="text-center mt-3">
                <a href="register.jsp">还没有账户？去注册</a>
                <!-- TODO: 杨哲同学负责实现 register.jsp 和 RegisterServlet -->
            </div>
        </form>
    </div>
</div>

</body>
</html>
