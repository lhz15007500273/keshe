package cn.itcast.web.servlet;

import cn.itcast.service.ActivityService;
import cn.itcast.service.impl.ActivityServiceImpl;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
@WebServlet("/delActivityServlet")
public class DelActivityServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        // 获取请求参数
        String id = request.getParameter("id");
        if (id != null && !id.isEmpty()) {
            int activityId = Integer.parseInt(id);
            ActivityService service = new ActivityServiceImpl();
            service.delete(activityId);
        }
        // 重定向回活动列表
        response.sendRedirect(request.getContextPath() + "/findActivityToVmaByPageServlet");
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        doGet(request, response);  // 使 POST 请求也调用 GET 方法
    }
}
