package cn.itcast.web.servlet;

import cn.itcast.domain.Activity;
import cn.itcast.service.ActivityService;
import cn.itcast.service.impl.ActivityServiceImpl;
import org.apache.commons.beanutils.BeanUtils;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.lang.reflect.InvocationTargetException;

import java.util.Map;

@WebServlet("/activityToVmaServlet")
public class ActivityToVmaServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        //1.设置编码
        request.setCharacterEncoding("utf-8");
        //2.获取参数
        Map<String, String[]> map = request.getParameterMap();
        //3.封装对象
        Activity activity= new Activity();
        try {
            BeanUtils.populate(activity,map);
        } catch (IllegalAccessException e) {
            e.printStackTrace();
        } catch (InvocationTargetException e) {
            e.printStackTrace();
        }

        //4.调用Service保存
        ActivityService service = new ActivityServiceImpl();
        service.addActivity(activity);

        //5.跳转到
        response.sendRedirect(request.getContextPath()+"/findActivityToVmaByPageServlet");
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        this.doPost(request, response);
    }
}
