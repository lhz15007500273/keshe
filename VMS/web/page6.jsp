<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<!DOCTYPE html>
<html lang="zh">
<head>
    <meta charset="UTF-8">
    <title>白沙社区清洁义工活动</title>
    <link rel="shortcut icon" href="${pageContext.request.contextPath}/imgs/favicon.ico" type="image/x-icon" />
    <style>
        body {
            font-family: Arial, sans-serif;
            margin: 0;
            padding: 20px;
            background-color: #f4f4f4;
            background-attachment: fixed;
            background-image: url('/imgs/bj.png');
        }
        h1, h2, h3 {
            color: #333;
        }
        .container {
            max-width: 800px;
            margin: auto;
            background: #fff;
            padding: 20px;
            border-radius: 8px;
            box-shadow: 0 0 10px rgba(0, 0, 0, 0.1);
        }
        .info {
            margin-bottom: 20px;
        }
        .footer {
            margin-top: 30px;
            text-align: center;
            font-size: 0.9em;
        }
        .header {
            display: flex;
            align-items: center;
            justify-content: space-between; /* 改为空间均匀分布 */
            padding: 10px 20px; /* 添加内边距 */
        }

        .header img {
            margin-right: 20px;
            height: 120px;
        }

        .nav {
            display: flex;
        }

        .nav a {
            color: #000;
            padding: 10px 15px;
            text-decoration: none;
            font-size: 30px;
        }

        .nav a:hover {
            background-color: #f8f9fa;
            border-radius: 5px;
        }

        /* 新增的管理员登录按钮样式 */
        .admin-login {
            background-color: #007bff; /* 按钮背景色 */
            color: white; /* 按钮文字颜色 */
            padding: 10px 20px; /* 按钮内边距 */
            border: none; /* 去掉边框 */
            border-radius: 5px; /* 圆角 */
            font-size: 20px; /* 字体大小 */
            cursor: pointer; /* 鼠标悬停时变为手型 */
        }

        /* 新增图片框的样式 */
        .image-container {
            text-align: center; /* 图片框居中 */
            margin: 20px 0; /* 上下外边距 */
        }

        .image-container img {
            max-width: 100%; /* 使图片适应父容器宽度 */
            height: auto; /* 保持图片比例 */
            border-radius: 10px; /* 圆角 */
            box-shadow: 0 0 5px rgba(0, 0, 0, 0.2); /* 阴影效果 */
        }

        .flex-container {
            display: flex; /* 使用flex布局 */
            align-items: flex-start; /* 垂直对齐 */
            gap: 20px; /* 元素之间的间距 */
        }


        .image-container img {
            width: 300px; /* 设置图片宽度为300px */
            height: 400px; /* 设置固定高度，拉长照片 */
            object-fit: auto; /* 保持图片比例并裁剪以适应容器 */
        }

        .info {
            flex: 1; /* 使信息区域占用剩余空间 */
        }
    </style>
</head>

<body>

<div class="header">
    <img src="${pageContext.request.contextPath}/imgs/图标.png" alt="志愿者信息管理系统图标">
    <div class="nav">
        <a href="${pageContext.request.contextPath}/index.jsp">首页</a>
        <a href="${pageContext.request.contextPath}/findJoinActivityByPageServlet">活动</a>
        <a href="${pageContext.request.contextPath}/volunteerInfo">个人中心</a>
        <a href="${pageContext.request.contextPath}/myActivityServlet">我的活动</a>
    </div>
    <!-- 管理员登录按钮 -->
    <button class="admin-login" onclick="location.href='${pageContext.request.contextPath}/alogin.jsp'">管理员登录</button>
    <div class="username">
        <%
            String username = (String) session.getAttribute("username");
            if (username != null) {
        %>
        欢迎，<strong><%= username %></strong>！
        <%
        } else {
        %>
        您还没有登录。
        <%
            }
        %>
    </div>
</div>

<div style="text-align: center; margin: 20px 0;">
    <img src="${pageContext.request.contextPath}/imgs/头.jpg" alt="" style="max-width: 100%; height: auto;">
</div>

<div class="container">


    <!-- 创建一个flex容器 -->
    <div class="flex-container">
        <!-- 插入图片框 -->
        <div class="image-container">
            <img src="${pageContext.request.contextPath}/imgs/6.png" alt="活动图片"> <!-- 替换为活动相关的图片 -->
        </div>
        <div class="info">
            <h1 class="title">白沙社区清洁义工活动</h1>
            <h3 class="subtitle">活动类型</h3>
            <p class="text">公共文明引导服务</p>

            <h3 class="subtitle">活动主题</h3>
            <p class="text">创文活动, 文明实践</p>

            <h3 class="subtitle">活动对象</h3>
            <p class="text">青少年</p>

            <h3 class="subtitle">所属区域</h3>
            <p class="text">蓬江区</p>

            <h3 class="subtitle">所属机构</h3>
            <p class="text">电子与信息工程学院青年志愿者协会</p>

            <h3 class="subtitle">报名信息</h3>
            <p class="text">截止报名时间：2024-09-15 9:00:00</p>
            <p class="text">招募人数：30人</p>
        </div>

        <!-- 添加CSS样式 -->
        <style>
            .title {
                font-size: 24px; /* 缩小标题字体大小 */
                margin-bottom: 10px; /* 调整标题下边距 */
            }

            .subtitle {
                font-size: 15px; /* 缩小副标题字体大小 */
                margin: 8px 0; /* 调整副标题上下边距 */
            }

            .text {
                font-size: 14px; /* 缩小文本字体大小 */
                margin: 4px 0; /* 调整文本上下边距 */
            }
        </style>

    </div>


    <h3>活动内容</h3>
    <ol>
        <li>活动名称：白沙社区清洁义工活动</li>
        <li>活动时间：2024年9月15日上午9:00-13:00</li>
        <li>活动地点：香港台山商会大楼</li>
        <li>活动人数：30人</li>
        <li>活动内容：打扫社区内卫生等</li>
    </ol>

    <h3>活动安排</h3>
    <p>活动状态：报名中</p>
    <p>限制参与年龄：16岁 - 60岁</p>
    <p>是否限制本机构：否</p>
    <p>是否接受新进义工报名：是</p>
    <p>是否适合亲子体验：否</p>
    <p>是否适合中学生参与：否</p>

    <h3>志愿者保障</h3>
    <p>活动时间：2024-09-15 9:00:00</p>
    <p>活动时长（小时）：4</p>
    <p>活动地址：江门市蓬江区白沙社区</p>

    <h3>联系人</h3>
    <p>李浩臻</p>
    <p>联系电话：15007500273</p>

    <div class="footer">
        <a href="/findJoinActivityByPageServlet" class="btn">去报名</a>
    </div>

    <style>
        .footer {
            text-align: center; /* 使内容居中 */
            padding: 20px; /* 添加一些内边距 */
        }

        .btn {
            display: inline-block; /* 使链接表现为块级元素 */
            padding: 10px 20px; /* 设置按钮的内边距 */
            background-color: #d71616; /* 设置按钮背景色 */
            color: white; /* 设置按钮文字颜色 */
            text-decoration: none; /* 去掉下划线 */
            border-radius: 5px; /* 设置圆角 */
            transition: background-color 0.3s; /* 设置背景色变化过渡效果 */
        }

        .btn:hover {
            background-color: #be1a1a; /* 设置悬停时按钮的背景色 */
        }
    </style>

</div>
</body>
</html>
