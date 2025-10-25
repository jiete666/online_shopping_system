<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <title>首页 - 在线购物系统</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body>

<!-- 简易导航栏 -->
<nav class="navbar navbar-expand-lg navbar-light bg-light">
    <div class="container-fluid">
        <a class="navbar-brand" href="#">在线商城</a>
        <div class="collapse navbar-collapse">
            <ul class="navbar-nav me-auto mb-2 mb-lg-0">
                <li class="nav-item">
                    <a class="nav-link active" href="#">首页</a>
                </li>
                <!-- TODO: 张毅栋同学负责商品模块 -->
                <li class="nav-item">
                    <a class="nav-link" href="#">商品列表</a>
                </li>
            </ul>
            <ul class="navbar-nav ms-auto">
                <!-- 判断用户是否登录 -->
                <c:choose>
                    <c:when test="${not empty sessionScope.currentUser}">
                        <!-- 已登录 -->
                        <li class="nav-item">
                            <!-- 显示昵称 -->
                            <a class="nav-link" href="#">欢迎, ${sessionScope.currentUser.username}</a>
                        </li>
                        <li class="nav-item">
                            <!-- TODO: 张毅栋同学负责购物车 -->
                            <a class="nav-link" href="#">购物车</a>
                        </li>
                        <li class="nav-item">
                            <!-- TODO: 房佳伟同学负责订单 -->
                            <a class="nav-link" href="#">我的订单</a>
                        </li>
                        <li class="nav-item">
                            <!-- TODO: 杨哲同学负责个人中心 -->
                            <a class="nav-link" href="#">个人中心</a>
                        </li>
                        <c:if test="${sessionScope.currentUser.isAdmin()}">
                            <li class="nav-item">
                                <!-- TODO: 房佳伟同学负责后台管理 -->
                                <a class="nav-link" href="#">后台管理</a>
                            </li>
                        </c:if>
                        <li class="nav-item">
                            <a class="nav-link" href="${pageContext.request.contextPath}/logout">退出登录</a>
                            <!-- TODO: 杨哲同学负责 LogoutServlet -->
                        </li>
                    </c:when>
                    <c:otherwise>
                        <!-- 未登录 -->
                        <li class="nav-item">
                            <a class="nav-link" href="${pageContext.request.contextPath}/login">登录</a>
                        </li>
                        <li class="nav-item">
                            <a class="nav-link" href="register.jsp">注册</a>
                        </li>
                    </c:otherwise>
                </c:choose>
            </ul>
        </div>
    </div>
</nav>

<!-- 页面主体内容 -->
<div class="container mt-4">
    <h1>欢迎来到在线书店</h1>
    <c:choose>
        <c:when test="${not empty sessionScope.currentUser}">
            <p>欢迎回来，${sessionScope.currentUser.username}！</p>
        </c:when>
        <c:otherwise>
            <p>请登录后享受更多服务</p>
        </c:otherwise>
    </c:choose>

    <!-- 分类导航 -->
    <div class="mb-4">
        <h3>图书分类</h3>
        <div class="d-flex gap-2 flex-wrap">
            <a href="#" class="btn btn-outline-primary">文学</a>
            <a href="#" class="btn btn-outline-primary">历史</a>
            <a href="#" class="btn btn-outline-primary">科技</a>
            <a href="#" class="btn btn-outline-primary">哲学</a>
            <a href="#" class="btn btn-outline-primary">艺术</a>
            <a href="#" class="btn btn-outline-primary">教育</a>
        </div>
    </div>

    <!-- 热门图书 -->
    <h3 class="mb-3">热门推荐</h3>
    <div class="row gap-4">
        <!-- 书籍商品卡片1 -->
        <div class="col-md-2">
            <div class="card h-100">
                <img src="https://placehold.co/600x800/EEE/333?text=Java编程思想" class="card-img-top" alt="Java编程思想">
                <div class="card-body">
                    <h5 class="card-title">Java编程思想</h5>
                    <p class="text-secondary">Bruce Eckel</p>
                    <p class="card-text text-danger">￥129.00</p>
                    <div class="d-flex gap-1">
                        <a href="#" class="btn btn-primary flex-1">查看详情</a>
                        <a href="#" class="btn btn-success">+</a>
                    </div>
                </div>
            </div>
        </div>
        
        <!-- 书籍商品卡片2 -->
        <div class="col-md-2">
            <div class="card h-100">
                <img src="https://placehold.co/600x800/EEE/333?text=深入理解Java虚拟机" class="card-img-top" alt="深入理解Java虚拟机">
                <div class="card-body">
                    <h5 class="card-title">深入理解Java虚拟机</h5>
                    <p class="text-secondary">周志明</p>
                    <p class="card-text text-danger">￥99.00</p>
                    <div class="d-flex gap-1">
                        <a href="#" class="btn btn-primary flex-1">查看详情</a>
                        <a href="#" class="btn btn-success">+</a>
                    </div>
                </div>
            </div>
        </div>
        
        <!-- 书籍商品卡片3 -->
        <div class="col-md-2">
            <div class="card h-100">
                <img src="https://placehold.co/600x800/EEE/333?text=算法导论" class="card-img-top" alt="算法导论">
                <div class="card-body">
                    <h5 class="card-title">算法导论</h5>
                    <p class="text-secondary">Thomas H. Cormen</p>
                    <p class="card-text text-danger">￥139.00</p>
                    <div class="d-flex gap-1">
                        <a href="#" class="btn btn-primary flex-1">查看详情</a>
                        <a href="#" class="btn btn-success">+</a>
                    </div>
                </div>
            </div>
        </div>
        
        <!-- 书籍商品卡片4 -->
        <div class="col-md-2">
            <div class="card h-100">
                <img src="https://placehold.co/600x800/EEE/333?text=设计模式" class="card-img-top" alt="设计模式">
                <div class="card-body">
                    <h5 class="card-title">设计模式</h5>
                    <p class="text-secondary">Erich Gamma</p>
                    <p class="card-text text-danger">￥108.00</p>
                    <div class="d-flex gap-1">
                        <a href="#" class="btn btn-primary flex-1">查看详情</a>
                        <a href="#" class="btn btn-success">+</a>
                    </div>
                </div>
            </div>
        </div>
        
        <!-- 书籍商品卡片5 -->
        <div class="col-md-2">
            <div class="card h-100">
                <img src="https://placehold.co/600x800/EEE/333?text=计算机网络" class="card-img-top" alt="计算机网络">
                <div class="card-body">
                    <h5 class="card-title">计算机网络</h5>
                    <p class="text-secondary">谢希仁</p>
                    <p class="card-text text-danger">￥89.00</p>
                    <div class="d-flex gap-1">
                        <a href="#" class="btn btn-primary flex-1">查看详情</a>
                        <a href="#" class="btn btn-success">+</a>
                    </div>
                </div>
            </div>
        </div>
    </div>
    
    <!-- 新书上架 -->
    <h3 class="mt-5 mb-3">新书上架</h3>
    <div class="row gap-4">
        <!-- 新书卡片1 -->
        <div class="col-md-2">
            <div class="card h-100">
                <img src="https://placehold.co/600x800/EEE/333?text=微服务架构设计" class="card-img-top" alt="微服务架构设计">
                <div class="card-body">
                    <h5 class="card-title">微服务架构设计</h5>
                    <p class="text-secondary">Chris Richardson</p>
                    <p class="card-text text-danger">￥119.00</p>
                    <div class="d-flex gap-1">
                        <a href="#" class="btn btn-primary flex-1">查看详情</a>
                        <a href="#" class="btn btn-success">+</a>
                    </div>
                </div>
            </div>
        </div>
        
        <!-- 新书卡片2 -->
        <div class="col-md-2">
            <div class="card h-100">
                <img src="https://placehold.co/600x800/EEE/333?text=Spring Boot实战" class="card-img-top" alt="Spring Boot实战">
                <div class="card-body">
                    <h5 class="card-title">Spring Boot实战</h5>
                    <p class="text-secondary">Craig Walls</p>
                    <p class="card-text text-danger">￥109.00</p>
                    <div class="d-flex gap-1">
                        <a href="#" class="btn btn-primary flex-1">查看详情</a>
                        <a href="#" class="btn btn-success">+</a>
                    </div>
                </div>
            </div>
        </div>
        
        <!-- 新书卡片3 -->
        <div class="col-md-2">
            <div class="card h-100">
                <img src="https://placehold.co/600x800/EEE/333?text=Python数据分析" class="card-img-top" alt="Python数据分析">
                <div class="card-body">
                    <h5 class="card-title">Python数据分析</h5>
                    <p class="text-secondary">Wes McKinney</p>
                    <p class="card-text text-danger">￥99.00</p>
                    <div class="d-flex gap-1">
                        <a href="#" class="btn btn-primary flex-1">查看详情</a>
                        <a href="#" class="btn btn-success">+</a>
                    </div>
                </div>
            </div>
        </div>
        
        <!-- 新书卡片4 -->
        <div class="col-md-2">
            <div class="card h-100">
                <img src="https://placehold.co/600x800/EEE/333?text=人工智能导论" class="card-img-top" alt="人工智能导论">
                <div class="card-body">
                    <h5 class="card-title">人工智能导论</h5>
                    <p class="text-secondary">Stuart Russell</p>
                    <p class="card-text text-danger">￥149.00</p>
                    <div class="d-flex gap-1">
                        <a href="#" class="btn btn-primary flex-1">查看详情</a>
                        <a href="#" class="btn btn-success">+</a>
                    </div>
                </div>
            </div>
        </div>
        
        <!-- 新书卡片5 -->
        <div class="col-md-2">
            <div class="card h-100">
                <img src="https://placehold.co/600x800/EEE/333?text=Docker实战" class="card-img-top" alt="Docker实战">
                <div class="card-body">
                    <h5 class="card-title">Docker实战</h5>
                    <p class="text-secondary">Jeff Nickoloff</p>
                    <p class="card-text text-danger">￥89.00</p>
                    <div class="d-flex gap-1">
                        <a href="#" class="btn btn-primary flex-1">查看详情</a>
                        <a href="#" class="btn btn-success">+</a>
                    </div>
                </div>
            </div>
        </div>
    </div>
</div>

</body>
</html>
