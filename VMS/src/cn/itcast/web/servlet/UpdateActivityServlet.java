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

@WebServlet("/updateActivityServlet")
public class UpdateActivityServlet extends HttpServlet {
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

            // 检查活动 ID 是否存在
            if (activity.getId() == null) {
                response.sendError(HttpServletResponse.SC_BAD_REQUEST, "活动ID缺失");
                return;
            }

            // 调用Service更新活动
            ActivityService service = new ActivityServiceImpl();
            service.updateActivity(activity);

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
