<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="utf-8">
    <meta http-equiv="X-UA-Compatible" content="IE=edge">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>志愿者信息管理系统</title>
    <link rel="shortcut icon" href="/imgs/favicon.ico" type="image/x-icon" />
    <link href="css/bootstrap.min.css" rel="stylesheet">
    <script src="js/jquery-2.1.0.min.js"></script>
    <script src="js/bootstrap.min.js"></script>
    <style type="text/css">
        td, th {
            text-align: center;
        }
    </style>
    <style>
        body {
            background-image: url('/imgs/背景.png');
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
    </style>

    <script>
        function deleteUser(id){
            // 用户安全提示
            if(confirm("您确定要删除吗？")){
                // 访问路径
                location.href="${pageContext.request.contextPath}/delUserServlet?id="+id;
            }
        }

        let lastActiveTime = new Date().getTime();
        const timeOut = 10000000000; // 设置超时时间: 10秒
        let timeRunning;

        // 监听键盘事件
        window.document.onkeypress = function () {
            lastActiveTime = new Date().getTime(); // 更新lastActiveTime
        };

        // 监听鼠标点击事件
        window.document.onclick = function () {
            lastActiveTime = new Date().getTime(); // 更新lastActiveTime
        };

        function checkTimeout() {
            let currentTime = new Date().getTime(); // 更新当前时间
            if (currentTime - lastActiveTime > timeOut) { // 判断是否超时
                // 清除定时器
                clearInterval(timeRunning);
                // 清除缓存
                window.localStorage.clear();
                // 跳到登录页
                alert("账号在10秒内无任何操作，现已被强制退出系统，请点击'确认'进行重新登录");
                location.href = '/login.jsp';
            }
        }

        $(function () {
            timeRunning = window.setInterval(checkTimeout, 5000100000); // 设置监测时间：5秒/次
        });
    </script>
</head>
<body>
<div class="container">
    <h3 style="text-align: center">志愿者活动列表</h3>

    <div style="float: left;">
        <form class="form-inline" action="${pageContext.request.contextPath}/findVolunteerByPageServlet" method="post">
            <input type="hidden" name="currentPage" value="${pb.currentPage}">
            <div class="form-group">
                <label for="exampleInputName2">志愿者姓名</label>
                <input type="text" name="name" value="${condition.name[0]}" class="form-control" id="exampleInputName2">
            </div>
            <div class="form-group">
                <label for="exampleInputName3">籍贯</label>
                <input type="text" name="address" value="${condition.address[0]}" class="form-control" id="exampleInputName3">
            </div>
            <div class="form-group">
                <label for="exampleInputEmail2">手机号码</label>
                <input type="text" name="phone" value="${condition.phone[0]}" class="form-control" id="exampleInputEmail2">
            </div>
            <button type="submit" class="btn btn-default">查询</button>
        </form>
    </div>
    <div style="float: right;margin: 5px;">
        <a class="btn btn-primary" href="${pageContext.request.contextPath}/add.jsp">新增</a>
    </div>

    <form id="form" action="${pageContext.request.contextPath}/delUserServlet" method="post">
        <table border="1" class="table table-bordered table-hover">
            <tr class="success">
                <th>义工编号</th>
                <th>姓名</th>
                <th>性别</th>
                <th>籍贯</th>
                <th>手机号码</th>
                <th>所属机构</th>
                <th>操作</th>
            </tr>
            <c:forEach var="volunteer" items="${pb.list}"> <!-- 修改为 pb.list 以支持分页 -->
                <tr>
                    <td>${volunteer.id}</td>
                    <td>${volunteer.name}</td>
                    <td>${volunteer.gender}</td>
                    <td>${volunteer.address}</td>
                    <td>${volunteer.phone}</td>
                    <td>${volunteer.organization}</td>
                    <td>
                        <a class="btn btn-default btn-sm" href="${pageContext.request.contextPath}/findUserServlet?id=${volunteer.id}">修改</a>
                        <a class="btn btn-default btn-sm" href="javascript:deleteUser(${volunteer.id});">删除</a>
                    </td>
                </tr>
            </c:forEach>
        </table>
    </form>

    <div>
        <nav aria-label="Page navigation">
            <ul class="pagination">
                <c:if test="${pb.currentPage == 1}">
                    <li class="disabled">
                        <span aria-hidden="true">&laquo;</span>
                    </li>
                </c:if>
                <c:if test="${pb.currentPage != 1}">
                    <li>
                        <a href="${pageContext.request.contextPath}/findVolunteerByPageServlet?currentPage=${pb.currentPage - 1}&rows=${pb.rows}${conditionParams}" aria-label="Previous">
                            <span aria-hidden="true">&laquo;</span>
                        </a>
                    </li>
                </c:if>
                <c:forEach begin="1" end="${pb.totalPage}" var="i">
                    <c:if test="${pb.currentPage == i}">
                        <li class="active"><a href="${pageContext.request.contextPath}/findVolunteerByPageServlet?currentPage=${i}&rows=${pb.rows}${conditionParams}">${i}</a></li>
                    </c:if>
                    <c:if test="${pb.currentPage != i}">
                        <li><a href="${pageContext.request.contextPath}/findVolunteerByPageServlet?currentPage=${i}&rows=${pb.rows}${conditionParams}">${i}</a></li>
                    </c:if>
                </c:forEach>
                <c:if test="${pb.currentPage == pb.totalPage}">
                    <li class="disabled">
                        <span aria-hidden="true">&raquo;</span>
                    </li>
                </c:if>
                <c:if test="${pb.currentPage != pb.totalPage}">
                    <li>
                        <a href="${pageContext.request.contextPath}/findVolunteerByPageServlet?currentPage=${pb.currentPage + 1}&rows=${pb.rows}${conditionParams}" aria-label="Next">
                            <span aria-hidden="true">&raquo;</span>
                        </a>
                    </li>
                </c:if>
                <span style="font-size: 16px; margin-left: 10px;">
                    共${pb.totalCount}条记录，共${pb.totalPage}页
                </span>
            </ul>
        </nav>
    </div>
</div>
</body>
</html>
