<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page pageEncoding="UTF-8" %>

<!DOCTYPE html>
<html lang="zh-CN"> <!-- 设置为简体中文 -->
<head>
  <meta charset="UTF-8">
  <meta http-equiv="X-UA-Compatible" content="IE=edge">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>我的活动</title>
  <link rel="shortcut icon" href="/imgs/favicon.ico" type="image/x-icon" />

  <script src="js/jquery-2.1.0.min.js"></script>
  <script src="js/bootstrap.min.js"></script>

  <style>
    body {
      background-attachment: fixed;
      background-image: url('/imgs/bj.png');
      background-repeat: repeat;
      font-family: 'Arial', sans-serif;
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

    .admin-login:hover {
      background-color: #0056b3; /* 鼠标悬停时的背景色 */
    }

    .container {
      margin: 20px auto;
      width: 80%;
      max-width: 1200px;
      background-color: white;
      padding: 20px;
      border-radius: 10px;
      box-shadow: 0 0 10px rgba(0, 0, 0, 0.1);
    }

    h2 {
      margin-bottom: 20px;
    }

    table {
      width: 100%;
      border-collapse: collapse;
    }

    th, td {
      text-align: center;
      padding: 12px;
      border: 1px solid #dee2e6;
    }

    th {
      background-color: #f1f1f1;
      font-weight: bold;
    }

    tbody tr:nth-child(even) {
      background-color: #f9f9f9;
    }

    tbody tr:hover {
      background-color: #f1f1f1;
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
  <h2 class="text-center">我的活动</h2>

  <table class="table table-bordered">
    <thead>
    <tr>
      <th>活动名称</th>
      <th>所属机构</th>
      <th>活动主题</th>
      <th>所需人数</th>
      <th>报名人数</th>
      <th>活动时间</th>
      <th>义工时</th>
    </tr>
    </thead>
    <tbody>
    <c:forEach var="activity" items="${activities}">
      <tr>
        <td>${activity.name}</td>
        <td>${activity.organization}</td>
        <td>${activity.theme}</td>
        <td>${activity.count}</td>
        <td>${activity.rcount}</td>
        <td>
          <fmt:formatDate value="${activity.date}" pattern="yyyy-MM-dd HH:mm" /> <!-- 使用格式化日期 -->
        </td>
        <td>${activity.time}</td>
      </tr>
    </c:forEach>
    </tbody>
  </table>
</div>

</body>
</html>
