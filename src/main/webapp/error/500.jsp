<%@ page contentType="text/html;charset=UTF-8" language="java" isErrorPage="true" %>
<html>
<head>
    <title>服务器错误 - 500</title>
    <style>
        body { font-family: Arial; background-color: #fff5f5; text-align: center; margin-top: 100px; }
        h1 { color: #e74c3c; }
        a { color: #007bff; text-decoration: none; }
        a:hover { text-decoration: underline; }
        .error-details { margin-top: 20px; padding: 10px; background-color: #ffebee; border-radius: 5px; display: inline-block; }
    </style>
</head>
<body>
<h1>500 - 服务器内部错误</h1>
<p>系统在处理您的请求时发生异常，请稍后再试。</p>
<% 
    // 显示简要错误信息（可选）
    Throwable exception = exception;
    if (exception != null) {
        String errorMessage = exception.getMessage();
        if (errorMessage != null && !errorMessage.isEmpty()) {
%>
<div class="error-details">
    <p>错误信息：<%= errorMessage %></p>
</div>
<% 
        }
    }
%>
<p><a href="<%=request.getContextPath()%>/login.jsp">返回登录页</a></p>
</body>
</html>
