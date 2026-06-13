package cn.itcast.web.servlet;

import cn.itcast.domain.Volunteer;
import cn.itcast.service.VolunteerService;
import cn.itcast.service.impl.VolunteerServiceImpl;
import org.apache.commons.beanutils.BeanUtils;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.lang.reflect.InvocationTargetException;
import java.util.Map;

@WebServlet("/updateUserServlet")
public class UpdateUserServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        //1.设置编码
        request.setCharacterEncoding("utf-8");
        //2.获取map
        Map<String, String[]> map = request.getParameterMap();
        //3.封装对象
        Volunteer Volunteer = new Volunteer();
        try {
            BeanUtils.populate(Volunteer,map);
        } catch (IllegalAccessException | InvocationTargetException e) {
            e.printStackTrace();
        }

        //4.调用Service修改
        VolunteerService service = new VolunteerServiceImpl();
        service.updateUser(Volunteer);

        //5.跳转到查询所有Servlet
        response.sendRedirect(request.getContextPath()+"/findVolunteerByPageServlet");
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        this.doPost(request, response);
    }
}

