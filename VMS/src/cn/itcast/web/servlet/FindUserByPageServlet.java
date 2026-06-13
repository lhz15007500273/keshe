package cn.itcast.web.servlet;

import cn.itcast.domain.PageBean;
import cn.itcast.domain.Volunteer;
import cn.itcast.service.VolunteerService;
import cn.itcast.service.impl.VolunteerServiceImpl;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.HashMap;
import java.util.List;
import java.util.Map;


@WebServlet("/findUserByPageServlet")
public class FindUserByPageServlet extends HttpServlet {

    private VolunteerService volunteerService = new VolunteerServiceImpl();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.setCharacterEncoding("utf-8");

        // 获取查询条件
        String name = req.getParameter("name");
        String address = req.getParameter("address");
        String phone = req.getParameter("phone");

        // 创建查询条件的 Map
        Map<String, String[]> condition = new HashMap<>();
        if (name != null && !name.trim().isEmpty()) {
            condition.put("name", new String[]{name});
        }
        if (address != null && !address.trim().isEmpty()) {
            condition.put("address", new String[]{address});
        }
        if (phone != null && !phone.trim().isEmpty()) {
            condition.put("phone", new String[]{phone});
        }

        // 分页参数
        String currentPage = req.getParameter("currentPage");
        String rows = req.getParameter("rows");

        // 设置默认值
        if (currentPage == null || currentPage.isEmpty()) {
            currentPage = "1";
        }
        if (rows == null || rows.isEmpty()) {
            rows = "5"; // 每页显示5条记录
        }

        // 调用service查询，获取分页结果
        PageBean<Volunteer> pb = volunteerService.findVolunteerByPage(currentPage, rows, condition);

        // 把查询到的结果保存到request域中
        req.setAttribute("volunteers", pb.getList());
        req.setAttribute("pb", pb);
        req.setAttribute("condition", condition); // 将条件传递给JSP

        // 转发到jsp页面
        req.getRequestDispatcher("/vmr.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        this.doGet(req, resp);
    }
}
