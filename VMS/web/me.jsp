<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <title>个人中心</title>
    <link rel="stylesheet" href="https://unpkg.com/element-ui/lib/theme-chalk/index.css">
    <script src="https://cdn.jsdelivr.net/npm/vue@2"></script>
    <script src="https://unpkg.com/element-ui/lib/index.js"></script>
    <link rel="shortcut icon" href="/imgs/favicon.ico" type="image/x-icon" />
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
            max-width: 1350px;
            margin: auto;
            background: #fff;
            padding: 20px;
            border-radius: 8px;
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


        .admin-login:hover {
            background-color: #0056b3; /* 鼠标悬停时的背景色 */
        }

        .warpper-right {
            flex: 1; /* 右侧自适应 */
            padding: 20px;
            overflow-y: cover; /* 允许垂直滚动 */
        }

        .el-card {
            margin-top: 20px; /* 上边距 */
        }

    </style>
</head>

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

</head>
<body>
<div class="header">
    <!-- (您的头部内容保持不变) -->
</div>

<!-- 在头部下方插入图片 -->
<div style="text-align: center; margin: 20px 0;">
    <img src="${pageContext.request.contextPath}/imgs/头.jpg" alt="" style="max-width: 100%; height: auto;">
</div>
<div class="container">
    <div class="warpper-right">
        <section class="app-main">
            <div class="container">
                <div class="warpper-right">
                    <section class="app-main">
                        <!-- 用户状态信息盒子 -->
                        <div class="el-card is-always-shadow">
                            <div class="el-card__header">
                                <div class="clearfix"><span>用户状态信息</span></div>
                            </div>
                            <div class="el-card__body">
                                <div class="margin-top el-descriptions">
                                    <div class="el-descriptions__body">
                                        <table class="el-descriptions__table is-bordered el-descriptions--medium">
                                            <tbody>
                                            <tr class="el-descriptions-row">
                                                <th class="el-descriptions-item__cell el-descriptions-item__label is-bordered-label">
                                                    <i class="el-icon-user"></i> 用户名
                                                </th>
                                                <td class="el-descriptions-item__cell is-bordered-cell">
                                                    <span id="username">${username}</span>
                                                </td>
                                                <th class="el-descriptions-item__cell el-descriptions-item__label is-bordered-label">
                                                    <i class="el-icon-user"></i> 用户姓名
                                                </th>
                                                <td class="el-descriptions-item__cell is-bordered-cell">
                                                    <span id="fname">${fname}</span>
                                                </td>
                                            </tr>
                                            <tr class="el-descriptions-row">
                                                <th class="el-descriptions-item__cell el-descriptions-item__label is-bordered-label">
                                                    <i class="el-icon-user"></i> 所属机构
                                                </th>
                                                <td class="el-descriptions-item__cell is-bordered-cell">
                                                    <span id="organization">${organization}</span>
                                                </td>
                                                <th class="el-descriptions-item__cell el-descriptions-item__label is-bordered-label">
                                                    <i class="el-icon-user"></i> 义工证号
                                                </th>
                                                <td class="el-descriptions-item__cell is-bordered-cell">
                                                    <span id="volunteer_id">${volunteer_id}</span>
                                                </td>
                                            </tr>
                                            <tr class="el-descriptions-row">
                                                <th colspan="1" class="el-descriptions-item__cell el-descriptions-item__label is-bordered-label">
                                                    <i class="el-icon-user"></i> 审核状态
                                                </th>
                                                <td class="el-descriptions-item__cell is-bordered-cell">
                                                    <span id="status">${status}</span>
                                                </td>
                                                <th colspan="1" class="el-descriptions-item__cell el-descriptions-item__label is-bordered-label">
                                                    <i class="el-icon-user"></i> 注册时间
                                                </th>
                                                <td class="el-descriptions-item__cell is-bordered-cell">
                                                    <span id="rdate">${rdate}</span>
                                                </td>
                                            </tr>
                                            </tbody>
                                        </table>
                                    </div>
                                </div>
                            </div>
                        </div>
                        <!-- 个人资料盒子 -->
                        <div class="el-card is-always-shadow">
                            <div class="el-card__header">
                                <div class="clearfix"><span>个人资料</span></div>
                            </div>
                            <div>
                                <button class="el-button el-button--primary" style="margin-left: 20px;"
                                        onclick="location.href='${pageContext.request.contextPath}/findMeServlet'">更新资料</button>
                            </div>
                            <div class="el-card__body">
                                <div class="margin-top el-descriptions">
                                    <div class="el-descriptions__body">
                                        <table class="el-descriptions__table is-bordered el-descriptions--medium">
                                            <tbody>
                                            <tr class="el-descriptions-row">
                                                <th class="el-descriptions-item__cell el-descriptions-item__label is-bordered-label">
                                                    <i class="el-icon-avatar"></i> 账号
                                                </th>
                                                <td class="el-descriptions-item__cell is-bordered-cell">
                                                    <span id="a_number">${a_number}</span>
                                                </td>
                                                <th class="el-descriptions-item__cell el-descriptions-item__label is-bordered-label">
                                                    <i class="el-icon-avatar"></i> 义工类型
                                                </th>
                                                <td class="el-descriptions-item__cell is-bordered-cell">
                                                    <span id="vType">${v_type}</span>
                                                </td>
                                            </tr>
                                            <tr class="el-descriptions-row">
                                                <th class="el-descriptions-item__cell el-descriptions-item__label is-bordered-label">
                                                    <i class="el-icon-people"></i> 真实姓名
                                                </th>
                                                <td class="el-descriptions-item__cell is-bordered-cell">
                                                    <span id="realName">${real_name}</span>
                                                </td>
                                                <th class="el-descriptions-item__cell el-descriptions-item__label is-bordered-label">
                                                    <i class="el-icon-user"></i> 性别
                                                </th>
                                                <td class="el-descriptions-item__cell is-bordered-cell">
                                                    <span id="gender">${gender}</span>
                                                </td>
                                            </tr>
                                            <tr class="el-descriptions-row">
                                                <th class="el-descriptions-item__cell el-descriptions-item__label is-bordered-label">
                                                    <i class="el-icon-date"></i> 出生年月
                                                </th>
                                                <td class="el-descriptions-item__cell is-bordered-cell">
                                                    <span id="dob">${dob}</span>
                                                </td>
                                                <th class="el-descriptions-item__cell el-descriptions-item__label is-bordered-label">
                                                    <i class="el-icon-ethnicity"></i> 民族
                                                </th>
                                                <td class="el-descriptions-item__cell is-bordered-cell">
                                                    <span id="ethnicity">${ethnicity}</span>
                                                </td>
                                            </tr>
                                            <tr class="el-descriptions-row">
                                                <th class="el-descriptions-item__cell el-descriptions-item__label is-bordered-label">
                                                    <i class="el-icon-id"></i> 证件类型
                                                </th>
                                                <td class="el-descriptions-item__cell is-bordered-cell">
                                                    <span id="idType">${id_type}</span>
                                                </td>
                                                <th class="el-descriptions-item__cell el-descriptions-item__label is-bordered-label">
                                                    <i class="el-icon-number"></i> 证件号码
                                                </th>
                                                <td class="el-descriptions-item__cell is-bordered-cell">
                                                    <span id="idNumber">${id_number}</span>
                                                </td>
                                            </tr>
                                            <tr class="el-descriptions-row">
                                                <th class="el-descriptions-item__cell el-descriptions-item__label is-bordered-label">
                                                    <i class="el-icon-phone"></i> 手机号码
                                                </th>
                                                <td class="el-descriptions-item__cell is-bordered-cell">
                                                    <span id="phone">${phone}</span>
                                                </td>
                                                <th class="el-descriptions-item__cell el-descriptions-item__label is-bordered-label">
                                                    <i class="el-icon-email"></i> 电子邮件
                                                </th>
                                                <td class="el-descriptions-item__cell is-bordered-cell">
                                                    <span id="email">${email}</span>
                                                </td>
                                            </tr>
                                            <tr class="el-descriptions-row">
                                                <th class="el-descriptions-item__cell el-descriptions-item__label is-bordered-label">
                                                    <i class="el-icon-map"></i> 居住地址
                                                </th>
                                                <td class="el-descriptions-item__cell is-bordered-cell">
                                                    <span id="residentialAddress">${address}</span>
                                                </td>
                                                <th class="el-descriptions-item__cell el-descriptions-item__label is-bordered-label">
                                                    <i class="el-icon-location"></i> 详细地址
                                                </th>
                                                <td class="el-descriptions-item__cell is-bordered-cell">
                                                    <span id="occupation">${residential_address}</span>
                                                </td>
                                            </tr>
                                            <tr class="el-descriptions-row">
                                                <th class="el-descriptions-item__cell el-descriptions-item__label is-bordered-label">
                                                    <i class="el-icon-graduation-cap"></i> 教育程度
                                                </th>
                                                <td class="el-descriptions-item__cell is-bordered-cell">
                                                    <span id="education">${education}</span>
                                                </td>
                                                <th class="el-descriptions-item__cell el-descriptions-item__label is-bordered-label">
                                                    <i class="el-icon-info"></i> 政治面貌
                                                </th>
                                                <td class="el-descriptions-item__cell is-bordered-cell">
                                                    <span id="politicalStatus">${political_status}</span>
                                                </td>
                                            </tr>
                                            </tbody>
                                        </table>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </section>
                </div>
            </div>

        </section>


    </div>
</div>
</body>
</html>
