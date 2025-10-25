<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>页面未找到 - 404</title>
    <style>
        body { font-family: Arial; background-color: #f9f9f9; text-align: center; margin-top: 100px; }
        h1 { color: #ff4444; }
        a { color: #007bff; text-decoration: none; }
        a:hover { text-decoration: underline; }
    </style>
</head>
<body>
<h1>404 - 页面未找到</h1>
<p>抱歉，您访问的页面不存在。</p>
<p><a href="<%=request.getContextPath()%>/login.jsp">返回登录页</a></p>
</body>
</html>
