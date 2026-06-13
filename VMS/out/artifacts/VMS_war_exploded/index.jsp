<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<!DOCTYPE html>
<html lang="zh-CN">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <link rel="shortcut icon" href="${pageContext.request.contextPath}/imgs/favicon.ico" type="image/x-icon" />
  <title>首页</title>
  <style>
    body {
      background-attachment: fixed;
      background-image: url('/imgs/bj.png');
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
      margin-left: 20px; /* 添加左边距，以避免与欢迎信息重叠 */
    }

    .admin-login:hover {
      background-color: #0056b3; /* 鼠标悬停时的背景色 */
    }

    .username {
      font-size: 18px; /* 字体大小 */
      color: #333; /* 字体颜色 */
    }

    /* 轮播图样式 */
    .wrap {
      width: 100%;
      height: 400px;
      overflow: hidden;
      position: relative;
      transition: all 1.5s;
    }

    .list {
      width: 100%;
      height: 100%;
      position: relative;
    }

    .images_1 {
      width: 100%;
      height: 100%;
    }

    .item {
      width: 100%;
      height: 100%;
      list-style: none;
      position: absolute;
      left: 0;
      opacity: 0;
      transition: all .8s;
    }

    .item.active {
      z-index: 10;
      opacity: 1;
    }

    .btn {
      width: 60px;
      height: 100px;
      z-index: 100;
      top: 150px;
      position: absolute;
      cursor: pointer;
      display: inline-block;
    }

    #leftBtn, #rightBtn {
      position: absolute;
      top: 140px;
      left: 30px;
      width: 30px;
      height: 50px;
      font-size: 60px;
      cursor: pointer;
    }

    #rightBtn {
      left: 1400px;
    }

    .pointList {
      list-style: none;
      padding-left: 0px;
      position: relative;
      display: flex;
      justify-content: center;
      margin-top: -30px;
    }

    .point {
      width: 10px;
      height: 10px;
      background-color: antiquewhite;
      border-radius: 100%;
      margin: 0 8px;
      border-style: solid;
      border-width: 2px;
      border-color: slategray;
      cursor: pointer;
    }

    .point.active {
      background-color: cadetblue;
    }

    .imgs {
      margin: 30px 0;
      display: flex;
      flex-wrap: wrap;
      justify-content: space-around;
    }

    .imgs div {
      height: auto; /* 改为自适应高度 */
      width: 22%;
      display: inline-block;
      overflow: visible; /* 允许内容溢出 */
      text-align: center; /* 使文本居中 */
      margin-bottom: 15px; /* 图片和文本之间的间距 */
    }

    .imgs p {
      font-size: 14px; /* 字体大小 */
      color: #333; /* 字体颜色 */
      padding: 5px; /* 增加内边距 */
    }

    .imgs img {
      height: 100%;
      width: 100%;
      background-size: cover;
      transition: all .3s ease .1s;
    }

    .imgs img:hover {
      transform: scale(1.2);
    }

    .imgs a {
      display: block;
      text-align: center;
      text-decoration: none; /* 去掉下划线 */
      color: black; /* 设置文字颜色 */
    }

    .imgs a:hover {
      opacity: 0.8; /* 鼠标悬停时透明度变化 */
    }

  </style>

</head>
<body>

<div class="header">
  <img src="${pageContext.request.contextPath}/imgs/图标.png" alt="志愿者信息管理系统图标">
  <div class="nav">
    <a href="${pageContext.request.requestURI}">首页</a>
    <a href="${pageContext.request.contextPath}/findJoinActivityByPageServlet">活动</a>
    <a href="${pageContext.request.contextPath}/volunteerInfo">个人中心</a>
    <a href="${pageContext.request.contextPath}/myActivityServlet">我的活动</a>
  </div>
  <!-- 管理员登录按钮 -->
  <button class="admin-login" onclick="location.href='${pageContext.request.contextPath}/alogin.jsp'">管理员登录</button>
  <div class="username"> <!-- 将欢迎信息放在这里 -->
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

<!-- 轮播图 -->
<div class="wrap">
  <ul class="list">
    <li class="item active"><img src="imgs/1.png" class="images_1"></li>
    <li class="item"><img src="imgs/2.png" class="images_1"></li>
    <li class="item"><img src="imgs/3.png" class="images_1"></li>
    <li class="item"><img src="imgs/4.png" class="images_1"></li>
  </ul>
  <ul class="pointList">
    <li class="point active" data-index=0></li>
    <li class="point" data-index=1></li>
    <li class="point" data-index=2></li>
    <li class="point" data-index=3></li>
  </ul>
  <div id="btntoo">
    <span class="btn" id="leftBtn"> < </span>
    <span class="btn" id="rightBtn"> > </span>
  </div>
</div>
<div class="">
  <h2>热门活动</h2>
</div>
<!-- 悬浮 -->
<div class="imgs">
  <div>
    <a href="page6.jsp">
      <img src="imgs/6.png" alt="Image 6">
      <p>白沙社区清洁义工活动</p>
    </a>
  </div>
  <div>
    <a href="page7.jsp">
      <img src="imgs/7.png" alt="Image 7">
      <p>敬老院探访</p>
    </a>
  </div>
  <div>
    <a href="page8.jsp">
      <img src="imgs/8.png" alt="Image 8">
      <p>爱心义卖</p>
    </a>
  </div>
  <div>
    <a href="page9.jsp">
      <img src="imgs/9.png" alt="Image 9">
      <p>院楼打扫活动</p>
    </a>
  </div>
</div>

<script>
  //轮播图
  let items = document.querySelectorAll(".item");
  let points = document.querySelectorAll(".point");
  let left = document.getElementById("leftBtn");
  let right = document.getElementById("rightBtn");
  let all = document.querySelector(".wrap");
  let index = 0;
  let time = 0;

  let clearActive = function () {
    for (let i = 0; i < items.length; i++) {
      items[i].className = 'item';
    }
    for (let j = 0; j < points.length; j++) {
      points[j].className = 'point';
    }
  }

  let goIndex = function () {
    clearActive();
    items[index].className = 'item active';
    points[index].className = 'point active';
  }

  let goLeft = function () {
    if (index === 0) {
      index = items.length - 1;
    } else {
      index--;
    }
    goIndex();
  }

  let goRight = function () {
    if (index < items.length - 1) {
      index++;
    } else {
      index = 0;
    }
    goIndex();
  }

  left.addEventListener('click', function () {
    goLeft();
    time = 0;
  });

  right.addEventListener('click', function () {
    goRight();
    time = 0;
  });

  for (let i = 0; i < points.length; i++) {
    points[i].addEventListener('click', function() {
      let pointIndex = this.getAttribute('data-index');
      index = pointIndex;
      goIndex();
      time = 0;
    });
  }

  let timer;
  function play(){
    timer = setInterval(() => {
      time++;
      if (time === 20) {
        goRight();
        time = 0;
      }
    }, 100);
  }
  play();
  all.onmousemove = function(){
    clearInterval(timer);
  };
  all.onmouseleave = function(){
    play();
  };
</script>

</body>
</html>
