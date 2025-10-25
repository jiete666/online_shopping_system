<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>注册 - 在线购物系统</title>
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
        .register-card {
            width: 100%;
            max-width: 450px;
            padding: 2rem;
            border: none;
            border-radius: 0.5rem;
            box-shadow: 0 4px 12px rgba(0,0,0,0.05);
        }
    </style>
</head>
<body>

<div class="card register-card">
    <div class="card-body">
        <h3 class="card-title text-center mb-4">用户注册</h3>

        <!-- 注册表单 -->
        <form action="${pageContext.request.contextPath}/register" method="POST">
            <div class="mb-3">
                <label for="username" class="form-label">用户名</label>
                <input type="text" class="form-control" id="username" name="username" required>
            </div>
            <div class="mb-3">
                <label for="password" class="form-label">密码</label>
                <input type="password" class="form-control" id="password" name="password" required>
            </div>
            <div class="mb-3">
                <label for="confirmPassword" class="form-label">确认密码</label>
                <input type="password" class="form-control" id="confirmPassword" name="confirmPassword" required>
            </div>
            <div class="mb-3">
                <label for="email" class="form-label">邮箱</label>
                <input type="email" class="form-control" id="email" name="email" required>
            </div>
            <div class="mb-3">
                <label for="phone" class="form-label">手机号</label>
                <input type="tel" class="form-control" id="phone" name="phone">
            </div>

            <!-- 显示注册错误信息 -->
            <c:if test="${not empty registerError}">
                <div class="alert alert-danger" role="alert">
                    ${registerError}
                </div>
            </c:if>

            <!-- 显示注册成功信息 -->
            <c:if test="${not empty registerSuccess}">
                <div class="alert alert-success" role="alert">
                    ${registerSuccess}
                </div>
            </c:if>

            <div class="d-grid">
                <button type="submit" class="btn btn-primary btn-lg">注 册</button>
            </div>

            <div class="text-center mt-3">
                <a href="login.jsp">已有账户？去登录</a>
            </div>
        </form>
    </div>
</div>

</body>
</html>