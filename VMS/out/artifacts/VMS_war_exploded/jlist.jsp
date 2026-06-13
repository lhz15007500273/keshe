<%-- Created by IntelliJ IDEA. User: 李浩臻 Date: 2024/9/25 --%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<!DOCTYPE html>
<html lang="zh-CN">
<head>
  <meta charset="utf-8">
  <meta http-equiv="X-UA-Compatible" content="IE=edge">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>活动</title>
  <link rel="shortcut icon" href="/imgs/favicon.ico" type="image/x-icon" />
  <link href="css/bootstrap.min.css" rel="stylesheet">
  <script src="js/jquery-2.1.0.min.js"></script>
  <script src="js/bootstrap.min.js"></script>
  <style type="text/css">
    td, th { text-align: center; }
    body {
      background-attachment: fixed;
      background-image: url('/imgs/bj.png');
      background-repeat: repeat;
    }
    .header {
      display: flex;
      align-items: center;
      justify-content: space-between;
      padding: 10px 20px;
    }
    .header img { margin-right: 20px; height: 120px; }
    .nav { display: flex; }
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
    .admin-login {
      background-color: #007bff;
      color: white;
      padding: 10px 20px;
      border: none;
      border-radius: 5px;
      font-size: 20px;
      cursor: pointer;
    }
    .admin-login:hover { background-color: #0056b3; }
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
  <h3 style="text-align: center">招募中</h3>
  <table border="1" class="table table-bordered table-hover">
    <tr class="success">
      <th>序号</th>
      <th>活动名称</th>
      <th>所属机构</th>
      <th>活动主题</th>
      <th>所需人数</th>
      <th>报名人数</th>
      <th>活动时间</th>
      <th>义工时</th>
      <th>操作</th>
    </tr>
    <c:forEach items="${pb.list}" var="activity" varStatus="s">
      <tr>
        <td>${s.count}</td>
        <td>${activity.name}</td>
        <td>${activity.organization}</td>
        <td>${activity.theme}</td>
        <td>${activity.count}</td>
        <td>${activity.rcount}</td>
        <td>
          <c:if test="${not empty activity.date}">
            <fmt:formatDate value="${activity.date}" pattern="yyyy-MM-dd HH:mm"/>
          </c:if>
        </td>
        <td>${activity.time}</td>
        <td>
          <a class="btn btn-success btn-sm" href="javascript:joinActivity(${activity.id});">报名</a>
        </td>
      </tr>
    </c:forEach>
  </table>

  <div>
    <nav aria-label="Page navigation">
      <ul class="pagination">
        <!-- 分页逻辑 -->
        <c:if test="${pb.currentPage != 1}">
          <li><a href="${pageContext.request.contextPath}/findActivityToVmaByPageServlet?currentPage=${pb.currentPage - 1}&rows=${pb.rows}${conditionParams}">&laquo;</a></li>
        </c:if>
        <c:forEach begin="1" end="${pb.totalPage}" var="i">
          <li class="${pb.currentPage == i ? 'active' : ''}">
            <a href="${pageContext.request.contextPath}/findActivityToVmaByPageServlet?currentPage=${i}&rows=${pb.rows}${conditionParams}">${i}</a>
          </li>
        </c:forEach>
        <c:if test="${pb.currentPage != pb.totalPage}">
          <li><a href="${pageContext.request.contextPath}/findActivityToVmaByPageServlet?currentPage=${pb.currentPage + 1}&rows=${pb.rows}${conditionParams}">&raquo;</a></li>
        </c:if>
      </ul>
    </nav>
  </div>
</div>

<!-- 报名弹窗 -->
<div class="modal fade" id="registrationModal" tabindex="-1" role="dialog" aria-hidden="true">
  <div class="modal-dialog" role="document">
    <div class="modal-content">
      <div class="modal-header">
        <h5 class="modal-title">填写报名信息</h5>
        <button type="button" class="close" data-dismiss="modal" aria-label="Close">
          <span aria-hidden="true">&times;</span>
        </button>
      </div>
      <div class="modal-body">

        <form id="registrationForm" action="/joinActivityServlet" method="POST">
          <input type="hidden" id="activityId" name="activityId">

          <div class="form-group">
            <label for="username">用户名</label>
            <input type="text" class="form-control" id="username" name="username" required>
          </div>
          <div class="form-group">
            <label for="realname">用户姓名</label>
            <input type="text" class="form-control" id="realname" name="realname" required>
          </div>
          <div class="form-group">
            <label for="organization">所属机构</label>
            <input type="text" class="form-control" id="organization" name="organization" required>
          </div>
          <div class="form-group">
            <label for="phone">联系方式</label>
            <input type="text" class="form-control" id="phone" name="phone" required>
          </div>
          <div class="form-group">
            <label for="status">是否为正式义工</label>
            <select class="form-control" id="status" name="status">
              <option value="是">是</option>
              <option value="否">否</option>
            </select>
          </div>
        </form>
      </div>
      <div class="modal-footer">
        <button type="button" class="btn btn-primary" onclick="submitRegistration()">提交</button>
        <button type="button" class="btn btn-secondary" data-dismiss="modal">取消</button>
      </div>
    </div>
  </div>
</div>

<script>

  function joinActivity(id) {
    document.getElementById('activityId').value = id; // 设置活动 ID
    console.log('Setting activityId to: ' + id); // 调试输出
    $('#registrationModal').modal('show'); // 显示报名模态框
  }


  function submitRegistration() {
    const formData = $('#registrationForm').serialize();
    $.ajax({
      url: '/joinActivityServlet',
      method: 'POST',
      data: formData,
      success: function(response) {
        if (response.success) {
          alert(response.success);
          $('#registrationModal').modal('hide');
        } else {
          alert(response.error); // 显示错误信息
        }
      },
      error: function(jqXHR, textStatus, errorThrown) {
        console.error('Error:', textStatus, errorThrown);
        alert('系统错误，请稍后重试');
      }
    });
  }


</script>

</body>
</html>
