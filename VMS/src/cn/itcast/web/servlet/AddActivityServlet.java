package cn.itcast.web.servlet;

import cn.itcast.domain.Activity;
import cn.itcast.service.ActivityService;
import cn.itcast.service.impl.ActivityServiceImpl;
import org.apache.commons.beanutils.BeanUtils;
import org.apache.commons.beanutils.ConvertUtils;
import org.apache.commons.beanutils.converters.DateConverter;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.lang.reflect.InvocationTargetException;

@WebServlet("/addActivityServlet")
public class AddActivityServlet extends HttpServlet {
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        // 设置请求编码，防止乱码
        request.setCharacterEncoding("UTF-8");

        // 注册DateConverter，指定日期格式
// 注册DateConverter，指定日期格式
        DateConverter dateConverter = new DateConverter();
        dateConverter.setPattern("yyyy-MM-dd'T'HH:mm"); // 修改为正确的日期格式
        ConvertUtils.register(dateConverter, java.util.Date.class);

        // 创建Activity对象
        Activity activity = new Activity();

        try {
            // 使用BeanUtils.populate()填充数据
            BeanUtils.populate(activity, request.getParameterMap());

            // 添加日志输出以调试
            System.out.println("Received Activity Data:");
            System.out.println("Name: " + activity.getName());
            System.out.println("Organization: " + activity.getOrganization());
            System.out.println("Theme: " + activity.getTheme());
            System.out.println("Count: " + activity.getCount());
            System.out.println("Date: " + activity.getDate());

            // 检查必要字段是否为空
            if (activity.getOrganization() == null || activity.getOrganization().trim().isEmpty()) {
                response.sendError(HttpServletResponse.SC_BAD_REQUEST, "所属机构不能为空");
                return;
            }

            // 调用Service添加活动
            ActivityService service = new ActivityServiceImpl();
            service.addActivity(activity);

            // 重定向到活动列表页面
            response.sendRedirect(request.getContextPath() + "/findActivityToVmaByPageServlet");
        } catch (IllegalAccessException | InvocationTargetException e) {
            e.printStackTrace();
            // 处理异常，跳转到错误页面或显示错误信息
            response.sendError(HttpServletResponse.SC_INTERNAL_SERVER_ERROR, "服务器内部错误");
        }
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        this.doPost(request, response);
    }
}
