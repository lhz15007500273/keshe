
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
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
    const timeOut = 10000; // 设置超时时间: 10s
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
        let currentTime = new Date().getTime(); // 更新当前时间
        if (currentTime - lastActiveTime > timeOut) { // 判断是否超时
            // 清除定时器
            clearInterval(timeRunning);
            // 清除缓存
            window.localStorage.clear();
            // 跳到登陆页
            alert("账号在10秒内无任何操作，现已被强制退出系统，请点击'确认'进行重新登录");
            location.href = '/login.jsp';
        }
    }

    $(function () {
        timeRunning = window.setInterval(checkTimeout, 5000); // 设置监测时间：5s/次
    });
</script>
<body>
<div class="container" style="width: 400px;">
    <h3 style="text-align: center;">修改</h3>
    <form action="${pageContext.request.contextPath}/updateUserServlet" method="post">
        <!-- 隐藏域 提交id-->
        <input type="hidden" name="id" value="${volunteer.id}">

        <div class="form-group">
            <label for="name">姓名：</label>
            <input type="text" class="form-control" id="name" name="name" value="${volunteer.name}" readonly="readonly" placeholder="请输入姓名" />
        </div>

        <div class="form-group">
            <label>性别：</label>
            <input type="radio" name="gender" value="男" <c:if test="${volunteer.gender == '男'}">checked</c:if>> 男
            <input type="radio" name="gender" value="女" <c:if test="${volunteer.gender == '女'}">checked</c:if>> 女
        </div>

        <div class="form-group">
            <label for="address">籍贯：</label>
            <select name="address" id="address" class="form-control">
                <c:choose>
                    <c:when test="${volunteer.address == '广东开平'}">
                        <option value="广东开平" selected>广东开平</option>
                        <option value="广东台山">广东台山</option>
                        <option value="广东恩平">广东恩平</option>
                        <option value="广东鹤山">广东鹤山</option>
                        <option value="江门新会区">江门新会区</option>
                        <option value="江门蓬江区">江门蓬江区</option>
                        <option value="江门江海区">江门江海区</option>
                    </c:when>
                    <c:when test="${volunteer.address == '广东台山'}">
                        <option value="广东开平">广东开平</option>
                        <option value="广东台山" selected>广东台山</option>
                        <option value="广东恩平">广东恩平</option>
                        <option value="广东鹤山">广东鹤山</option>
                        <option value="江门新会区">江门新会区</option>
                        <option value="江门蓬江区">江门蓬江区</option>
                        <option value="江门江海区">江门江海区</option>
                    </c:when>
                    <c:when test="${volunteer.address == '广东恩平'}">
                        <option value="广东开平">广东开平</option>
                        <option value="广东台山">广东台山</option>
                        <option value="广东恩平" selected>广东恩平</option>
                        <option value="广东鹤山">广东鹤山</option>
                        <option value="江门新会区">江门新会区</option>
                        <option value="江门蓬江区">江门蓬江区</option>
                        <option value="江门江海区">江门江海区</option>
                    </c:when>
                    <c:when test="${volunteer.address == '广东鹤山'}">
                        <option value="广东开平">广东开平</option>
                        <option value="广东台山">广东台山</option>
                        <option value="广东恩平">广东恩平</option>
                        <option value="广东鹤山" selected>广东鹤山</option>
                        <option value="江门新会区">江门新会区</option>
                        <option value="江门蓬江区">江门蓬江区</option>
                        <option value="江门江海区">江门江海区</option>
                    </c:when>

                    <c:when test="${volunteer.address == '江门新会区'}">
                        <option value="广东开平">广东开平</option>
                        <option value="广东台山" >广东台山</option>
                        <option value="广东恩平">广东恩平</option>
                        <option value="广东鹤山">广东鹤山</option>
                        <option value="江门新会区" selected>江门新会区</option>
                        <option value="江门蓬江区">江门蓬江区</option>
                        <option value="江门江海区">江门江海区</option>
                    </c:when>
                    <c:when test="${volunteer.address == '江门蓬江区'}">
                        <option value="广东开平">广东开平</option>
                        <option value="广东台山">广东台山</option>
                        <option value="广东恩平">广东恩平</option>
                        <option value="广东鹤山">广东鹤山</option>
                        <option value="江门新会区">江门新会区</option>
                        <option value="江门蓬江区" selected>江门蓬江区</option>
                        <option value="江门江海区">江门江海区</option>
                    </c:when>
                    <c:when test="${volunteer.address == '江门江海区'}">
                        <option value="广东开平">广东开平</option>
                        <option value="广东台山" >广东台山</option>
                        <option value="广东恩平">广东恩平</option>
                        <option value="广东鹤山">广东鹤山</option>
                        <option value="江门新会区">江门新会区</option>
                        <option value="江门蓬江区">江门蓬江区</option>
                        <option value="江门江海区" selected>江门江海区</option>
                    </c:when>
                </c:choose>
            </select>
        </div>

        <div class="form-group">
            <label for="phone">联系方式：</label>
            <input type="text" id="phone" class="form-control" value="${volunteer.phone}" name="phone" placeholder="请输入手机号码"/>
        </div>

        <div class="form-group">
            <label for="organization">所属机构：</label>
            <input type="text" class="form-control" id="organization" name="organization" value="${volunteer.organization}" placeholder="请输入所属机构">
        </div>

        <div class="form-group" style="text-align: center">
            <input class="btn btn-primary" type="submit" value="提交" />
            <input class="btn btn-default" id="back" type="button" value="返回" onclick="window.location.href='${pageContext.request.contextPath}/findUserByPageServlet'" />
        </div>
    </form>
</div>
</body>
</html>
