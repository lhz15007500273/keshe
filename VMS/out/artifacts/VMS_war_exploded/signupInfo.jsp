<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<%@ page import="java.util.List" %>
<%@ page import="cn.itcast.domain.Signup" %>
<%@ page import="cn.itcast.dao.impl.SignupDAO" %>

<%
    // 设置请求的字符编码为UTF-8以处理中文输入
    request.setCharacterEncoding("UTF-8");

    // 获取并验证参数
    String activityIdParam = request.getParameter("activity_id");
    int activityId = 0;
    try {
        if (activityIdParam != null && !activityIdParam.isEmpty()) {
            activityId = Integer.parseInt(activityIdParam);
        }
    } catch (NumberFormatException e) {
        activityId = 0;  // 默认活动ID无效时处理
    }

    String username = request.getParameter("username");
    String realname = request.getParameter("realname");
    String organization = request.getParameter("organization");

    // 查询报名信息
    List<Signup> signupList = SignupDAO.searchSignup(activityId, username, realname, organization);
    request.setAttribute("signupList", signupList);
%>

<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="utf-8">
    <title>报名信息</title>
    <link href="css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="css/style.css">  <!-- 将样式提取到外部CSS文件 -->
    <link rel="shortcut icon" href="/imgs/favicon.ico" type="image/x-icon" />
</head>
<style>
    body {
        background-attachment: fixed;
        background-image: url('/imgs/bj.png');
        background-repeat: repeat;
    }
</style>
<body>
<div class="container">
    <h3>报名信息</h3>

    <!-- 搜索框 -->
    <form method="POST" action=""> <!-- 使用POST方式确保中文字符不受GET编码影响 -->
        <input type="hidden" name="activity_id" value="${activityId}"/>  <!-- 确保传递活动ID -->
        <div class="form-group row">
            <label class="col-sm-1 col-form-label">用户名</label>
            <div class="col-sm-3">
                <input type="text" name="username" class="form-control" value="${fn:escapeXml(param.username)}" placeholder="请输入用户名"/>
            </div>
            <label class="col-sm-1 col-form-label">姓名</label>
            <div class="col-sm-3">
                <input type="text" name="realname" class="form-control" value="${fn:escapeXml(param.realname)}" placeholder="请输入姓名"/>
            </div>
            <label class="col-sm-1 col-form-label">所属机构</label>
            <div class="col-sm-3">
                <input type="text" name="organization" class="form-control" value="${fn:escapeXml(param.organization)}" placeholder="请输入所属机构"/>
            </div>
        </div>
        <button type="submit" class="btn btn-primary">查询</button>
    </form>

    <table class="table table-bordered table-hover mt-3">
        <thead>
        <tr>
            <th>用户名</th>
            <th>姓名</th>
            <th>所属机构</th>
            <th>手机号码</th>
            <th>是否为正式义工</th>
        </tr>
        </thead>
        <tbody>
        <c:forEach items="${signupList}" var="signup">
            <tr>
                <td>${fn:escapeXml(signup.username)}</td>
                <td>${fn:escapeXml(signup.realname)}</td>
                <td>${fn:escapeXml(signup.organization)}</td>
                <td>${fn:escapeXml(signup.phone)}</td>
                <td>${signup.status ? '是' : '否'}</td>
            </tr>
        </c:forEach>
        <c:if test="${empty signupList}">
            <tr>
                <td colspan="5" class="text-center">没有符合条件的报名信息。</td>
            </tr>
        </c:if>
        </tbody>
    </table>
</div>
</body>
</html>
