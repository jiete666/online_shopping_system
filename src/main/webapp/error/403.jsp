<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>访问被禁止 - 403</title>
    <style>
        body { font-family: Arial; background-color: #fff8e1; text-align: center; margin-top: 100px; }
        h1 { color: #ff9800; }
        a { color: #007bff; text-decoration: none; }
        a:hover { text-decoration: underline; }
    </style>
</head>
<body>
<h1>403 - 访问被禁止</h1>
<p>抱歉，您没有权限访问此资源。</p>
<p><a href="<%=request.getContextPath()%>/login.jsp">返回登录页</a></p>
</body>
</html>