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
    <title>添加活动</title>
    <link rel="shortcut icon" href="/imgs/favicon.ico" type="image/x-icon" />
    <link href="css/bootstrap.min.css" rel="stylesheet">
    <script src="js/jquery-2.1.0.min.js"></script>
    <script src="js/bootstrap.min.js"></script>
</head>
<body>
<div class="container" style="width: 400px;">
    <h3 style="text-align: center;">添加活动</h3>
    <form action="${pageContext.request.contextPath}/addActivityServlet" method="post">
        <!-- 活动名称 -->
        <div class="form-group">
            <label for="name">活动名称：</label>
            <input type="text" class="form-control" id="name" name="name" placeholder="请输入活动名称" required />
        </div>

        <!-- 所属机构 -->
        <div class="form-group">
            <label for="organization">所属机构：</label>
            <input type="text" class="form-control" id="organization" name="organization" placeholder="请输入所属机构" required />
        </div>

        <!-- 活动主题 -->
        <div class="form-group">
            <label>活动主题：</label><br/>
            <input type="radio" name="theme" value="创文活动" checked="checked"/> 创文活动
            <input type="radio" name="theme" value="文明实践"/> 文明实践
            <input type="radio" name="theme" value="乡村振兴"/> 乡村振兴
            <input type="radio" name="theme" value="其他"/> 其他
        </div>

        <!-- 所需人数 -->
        <div class="form-group">
            <label for="count">所需人数：</label>
            <input type="number" class="form-control" id="count" name="count" placeholder="请输入人数" required min="1">
        </div>

        <!-- 活动日期 -->
        <div class="form-group">
            <label for="date">活动时间：</label>
            <input type="datetime-local" class="form-control" id="date" name="date" value="<fmt:formatDate value='${activity.date}' pattern='yyyy-MM-dd\'T\'HH:mm'/>" />
        </div>

        <div class="form-group">
            <label for="time">义工时：</label>
            <input type="number" class="form-control" id="time" name="time" placeholder="请输入义工时" required min="1">
        </div>


        <!-- 提交按钮 -->
        <div class="form-group" style="text-align: center">
            <input class="btn btn-primary" type="submit" value="添加" />
            <input class="btn btn-default" id="back" type="button" value="返回" onclick="window.location.href='${pageContext.request.contextPath}/findActivityToVmaByPageServlet'" />
        </div>
    </form>
</div>
</body>
</html>
