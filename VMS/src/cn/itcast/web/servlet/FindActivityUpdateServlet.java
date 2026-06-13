package cn.itcast.web.servlet;

import cn.itcast.domain.Activity;
import cn.itcast.service.ActivityService;
import cn.itcast.service.impl.ActivityServiceImpl;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet("/findActivityUpdateServlet")
public class FindActivityUpdateServlet extends HttpServlet {
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        // 获取活动ID
        String idStr = request.getParameter("id");
        if (idStr == null || idStr.trim().isEmpty()) {
            response.sendError(HttpServletResponse.SC_BAD_REQUEST, "活动ID缺失");
            return;
        }

        try {
            Integer id = Integer.parseInt(idStr);

            // 调用Service查询活动
            ActivityService service = new ActivityServiceImpl();
            Activity activity = service.findActivityById(id); // 传递 Integer 类型的 id

            if (activity == null) {
                response.sendError(HttpServletResponse.SC_NOT_FOUND, "未找到指定的活动");
                return;
            }

            // 将活动对象存入request
            request.setAttribute("activity", activity);

            // 转发到 aupdate.jsp 页面
            request.getRequestDispatcher("/aupdate.jsp").forward(request, response);
        } catch (NumberFormatException e) {
            response.sendError(HttpServletResponse.SC_BAD_REQUEST, "无效的活动ID格式");
        }
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        this.doPost(request, response);
    }
}
