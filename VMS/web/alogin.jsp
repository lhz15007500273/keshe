<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="utf-8"/>
    <meta http-equiv="X-UA-Compatible" content="IE=edge"/>
    <meta name="viewport" content="width=device-width, initial-scale=1"/>
    <title>登录</title>
    <link rel="shortcut icon" href="${pageContext.request.contextPath}/imgs/favicon.ico" type="image/x-icon" />
    <link href="${pageContext.request.contextPath}/css/bootstrap.min.css" rel="stylesheet">
    <script src="${pageContext.request.contextPath}/js/jquery-2.1.0.min.js"></script>
    <script src="${pageContext.request.contextPath}/js/bootstrap.min.js"></script>
    <script type="text/javascript">
        function refreshCode(){
            var vcode = document.getElementById("vcode");
            vcode.src = "${pageContext.request.contextPath}/checkCodeServlet?time=" + new Date().getTime();
        }
    </script>
    <style>
        body {
            background-image: url('${pageContext.request.contextPath}/imgs/背景.png');
            background-size: cover;
            background-repeat: no-repeat;
            background-attachment: fixed;
        }
        .container {
            background: rgba(255, 255, 255, 0.8);
            padding: 20px;
            border-radius: 10px;
            box-shadow: 0 0 10px rgba(0, 0, 0, 0.1);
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

    </style>
</head>
<body>
<div class="container" style="width: 400px;">
    <h3 style="text-align: center;">登录</h3>
    <form action="${pageContext.request.contextPath}/aloginServlet" method="post">
        <div class="form-group">
            <label for="volunteer">用户名：</label>
            <input type="text" name="username" class="form-control" id="volunteer" placeholder="请输入管理员用户名" required/>
        </div>

        <div class="form-group">
            <label for="password">密码：</label>
            <input type="password" name="password" class="form-control" id="password" placeholder="请输入密码" required/>
        </div>

        <div class="form-inline">
            <label for="vcode">验证码：</label>
            <input type="text" name="verifycode" class="form-control" id="verifycode" placeholder="请输入验证码" style="width: 120px;" required/>
            <a href="javascript:refreshCode();">
                <img src="${pageContext.request.contextPath}/checkCodeServlet" title="看不清点击刷新" id="vcode"/>
            </a>
        </div>
        <hr/>
        <div class="form-group" style="text-align: center;">
            <input class="btn btn btn-primary" type="submit" value="登录">
        </div>
    </form>

    <c:if test="${not empty login_msg}">
        <div class="alert alert-warning alert-dismissible" role="alert">
            <button type="button" class="close" data-dismiss="alert" >
                <span>&times;</span>
            </button>
            <strong>${login_msg}</strong>
        </div>
    </c:if>
</div>
</body>
</html>
