<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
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


        let lastActiveTime = new Date().getTime();
        const timeOut = 100000000; // 设置超时时间: 10s
        let timeRunning;

        window.document.onkeypress = function () {
            lastActiveTime = new Date().getTime();
        }

        window.document.onclick = function () {
            lastActiveTime = new Date().getTime();
        }

        function checkTimeout() {
            let currentTime = new Date().getTime();
            if (currentTime - lastActiveTime > timeOut) {
                clearInterval(timeRunning);
                window.localStorage.clear();
                alert("账号在10秒内无任何操作，现已被强制退出系统，请点击'确认'进行重新登录");
                location.href = '/login.jsp';
            }
        }

        $(function () {
            timeRunning = window.setInterval(checkTimeout, 50000000); // 设置监测时间：5s/次
        });
    </script>
</head>
<body>
<div class="container">
    <h3 style="text-align: center">
        <a class="btn btn-primary" href="${pageContext.request.contextPath}/findActivityToVmaByPageServlet" style="background-color: rgba(255,174,0,0.29); color: black;">志愿者活动管理</a>
        <a class="btn btn-primary" href="${pageContext.request.contextPath}/findVolunteerByPageServlet" style="background-color: rgba(255,174,0,0.29); color: black;">志愿者信息管理</a>

    </h3>


    <form id="form" action="${pageContext.request.contextPath}/delSelectedServlet" method="post">
        <table border="1" class="table table-bordered table-hover">
            <tr class="success">
                <th>序号</th>
                <th>活动名称</th>
                <th>所属机构</th>
                <th>活动主题</th>
                <th>所需人数</th>
                <th>活动人数</th>
                <th>活动时间</th>
                <th>义工时</th>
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
                        <a href="${pageContext.request.contextPath}/findActivityByPageServlet?currentPage=${pb.currentPage - 1}&rows=5${conditionParams}" aria-label="Previous">
                            <span aria-hidden="true">&laquo;</span>
                        </a>
                    </li>
                </c:if>
                <c:forEach begin="1" end="${pb.totalPage}" var="i">
                    <c:if test="${pb.currentPage == i}">
                        <li class="active"><a href="${pageContext.request.contextPath}/findActivityByPageServlet?currentPage=${i}&rows=5${conditionParams}">${i}</a></li>
                    </c:if>
                    <c:if test="${pb.currentPage != i}">
                        <li><a href="${pageContext.request.contextPath}/findActivityByPageServlet?currentPage=${i}&rows=5${conditionParams}">${i}</a></li>
                    </c:if>
                </c:forEach>
                <c:if test="${pb.currentPage == pb.totalPage}">
                    <li class="disabled">
                        <span aria-hidden="true">&raquo;</span>
                    </li>
                </c:if>
                <c:if test="${pb.currentPage != pb.totalPage}">
                    <li>
                        <a href="${pageContext.request.contextPath}/findActivityByPageServlet?currentPage=${pb.currentPage + 1}&rows=5${conditionParams}" aria-label="Next">
                            <span aria-hidden="true">&raquo;</span>
                        </a>
                    </li>
                </c:if>
                <span style="font-size: 25px; margin-left: 5px;">
                    共${pb.totalCount}条记录，共${pb.totalPage}页
                </span>
            </ul>
        </nav>
    </div>
</div>
</body>
</html>
