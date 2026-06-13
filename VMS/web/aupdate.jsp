<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
  <!-- 指定字符集 -->
  <meta charset="utf-8">
  <meta http-equiv="X-UA-Compatible" content="IE=edge">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>修改</title>
  <link rel="shortcut icon" href="/imgs/favicon.ico" type="image/x-icon" />
  <link href="css/bootstrap.min.css" rel="stylesheet">
  <script src="js/jquery-2.1.0.min.js"></script>
  <script src="js/bootstrap.min.js"></script>
</head>
<script>
  let lastActiveTime = new Date().getTime();
  const timeOut = 100000000; // 设置超时时间: 10秒
  let timeRunning;

  // 监听键盘事件
  window.document.onkeypress = function () {
    lastActiveTime = new Date().getTime(); // 更新lastActiveTime
  }

  // 监听鼠标点击事件
  window.document.onclick = function () {
    lastActiveTime = new Date().getTime(); // 更新lastActiveTime
  }

  function checkTimeout() {
    let currentTime = new Date().getTime(); // 获取当前时间
    if (currentTime - lastActiveTime > timeOut) { // 判断是否超时
      // 清除定时器
      clearInterval(timeRunning);
      // 清除缓存
      window.localStorage.clear();
      // 跳到登录页面
      alert("账号在10秒内无任何操作，现已被强制退出系统，请点击'确认'进行重新登录");
      location.href = '${pageContext.request.contextPath}/login.jsp';
    }
  }

  $(function () {
    timeRunning = window.setInterval(checkTimeout, 5000000); // 设置监测时间：5秒一次
  });
</script>
<body>
<div class="container" style="width: 400px;">
  <h3 style="text-align: center;">修改</h3>
  <form action="${pageContext.request.contextPath}/updateActivityServlet" method="post">
    <!-- 隐藏域 提交活动ID -->
    <input type="hidden" name="id" value="${activity.id}">

    <div class="form-group">
      <label for="name">活动名称：</label>
      <input type="text" class="form-control" id="name" name="name" value="${activity.name}" placeholder="请输入活动名称" />
    </div>

    <div class="form-group">
      <label for="organization">所属机构：</label>
      <input type="text" class="form-control" id="organization" name="organization" value="${activity.organization}" readonly="readonly" placeholder="请输入所属机构" />
    </div>

    <div class="form-group">
      <label>活动主题：</label><br/>
      <c:choose>
        <c:when test="${activity.theme == '创文活动'}">
          <input type="radio" name="theme" value="创文活动" checked="checked"/> 创文活动
          <input type="radio" name="theme" value="文明实践"/> 文明实践
          <input type="radio" name="theme" value="乡村振兴"/> 乡村振兴
          <input type="radio" name="theme" value="其他"/> 其他
        </c:when>
        <c:when test="${activity.theme == '文明实践'}">
          <input type="radio" name="theme" value="创文活动"/> 创文活动
          <input type="radio" name="theme" value="文明实践" checked="checked"/> 文明实践
          <input type="radio" name="theme" value="乡村振兴"/> 乡村振兴
          <input type="radio" name="theme" value="其他"/> 其他
        </c:when>
        <c:when test="${activity.theme == '乡村振兴'}">
          <input type="radio" name="theme" value="创文活动"/> 创文活动
          <input type="radio" name="theme" value="文明实践"/> 文明实践
          <input type="radio" name="theme" value="乡村振兴" checked="checked"/> 乡村振兴
          <input type="radio" name="theme" value="其他"/> 其他
        </c:when>
        <c:otherwise>
          <input type="radio" name="theme" value="创文活动"/> 创文活动
          <input type="radio" name="theme" value="文明实践"/> 文明实践
          <input type="radio" name="theme" value="乡村振兴"/> 乡村振兴
          <input type="radio" name="theme" value="其他" checked="checked"/> 其他
        </c:otherwise>
      </c:choose>
    </div>

    <div class="form-group">
      <label for="count">所需人数：</label>
      <input type="text" class="form-control" id="count" name="count" value="${activity.count}" placeholder="请输入人数">
    </div>

    <div class="form-group">
      <label for="rcount">报名人数：</label>
      <input type="text" class="form-control" id="rcount" name="rcount" value="${activity.rcount}" readonly="readonly" placeholder="" />
    </div>

    <div class="form-group">
      <label for="date">活动时间：</label>
      <input type="datetime-local" class="form-control" id="date" name="date" value="<fmt:formatDate value='${activity.date}' pattern='yyyy-MM-dd\'T\'HH:mm'/>" />
    </div>

    <div class="form-group">
    <label for="time">义工时：</label>
    <input type="text" class="form-control" id="time" name="time" value="${activity.time}" placeholder="请输入人数">
</div>


<div class="form-group" style="text-align: center">
      <input class="btn btn-primary" type="submit" value="更新" />
      <input class="btn btn-default" id="back" type="button" value="返回" onclick="window.location.href='${pageContext.request.contextPath}/findActivityToVmaByPageServlet'" />
    </div>
  </form>
</div>
</body>
</html>
