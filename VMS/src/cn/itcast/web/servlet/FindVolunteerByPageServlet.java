package cn.itcast.web.servlet;

import cn.itcast.domain.Volunteer;
import cn.itcast.domain.PageBean;
import cn.itcast.service.VolunteerService;
import cn.itcast.service.impl.VolunteerServiceImpl;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.Map;

@WebServlet("/findVolunteerByPageServlet")
public class FindVolunteerByPageServlet extends HttpServlet {
    private VolunteerService volunteerService = new VolunteerServiceImpl();

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        // 设置请求编码格式
        request.setCharacterEncoding("utf-8");

        // 获取请求参数
        String currentPage = request.getParameter("currentPage");
        String rows = request.getParameter("rows");

        // 如果当前页码或每页行数为空，设定默认值
        if (currentPage == null || "".equals(currentPage)) {
            currentPage = "1";  // 默认第一页
        }

        if (rows == null || "".equals(rows)) {
            rows = "5";  // 默认每页显示5条记录
        }

        // 获取查询条件参数
        Map<String, String[]> condition = request.getParameterMap();

        // 调用Service层进行分页查询
        PageBean<Volunteer> pb = volunteerService.findVolunteerByPage(currentPage, rows, condition);

        // 将PageBean对象存储到request域中
        request.setAttribute("pb", pb);

        // 将查询条件也存储到request域中，以便在页面回显数据
        request.setAttribute("condition", condition);

        // 转发到vmr.jsp页面展示分页数据
        request.getRequestDispatcher("/findUserByPageServlet").forward(request, response);
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        this.doPost(request, response);
    }

}

