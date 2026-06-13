package cn.itcast.web.servlet;

import cn.itcast.domain.UserProfile;
import cn.itcast.service.UserProfileService;
import cn.itcast.service.impl.UserProfileServiceImpl;
import org.apache.commons.beanutils.BeanUtils;
import org.apache.commons.beanutils.ConvertUtils;
import org.apache.commons.beanutils.converters.DateConverter;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet("/meUpdateServlet")
public class MeUpdateServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        // 设置请求编码，防止乱码
        request.setCharacterEncoding("UTF-8");

        // 注册DateConverter，指定日期格式
        DateConverter dateConverter = new DateConverter();
        dateConverter.setPattern("yyyy-MM-dd"); // 日期格式为 yyyy-MM-dd
        ConvertUtils.register(dateConverter, java.util.Date.class);

        // 创建UserProfile对象
        UserProfile userProfile = new UserProfile();

        try {
            // 使用BeanUtils.populate()填充数据
            BeanUtils.populate(userProfile, request.getParameterMap());

            // 检查用户账号是否存在
            if (userProfile.getA_number() == null || userProfile.getA_number().isEmpty()) {
                response.sendError(HttpServletResponse.SC_BAD_REQUEST, "账号缺失");
                return;
            }

            // 调用Service更新用户信息
            UserProfileService service = new UserProfileServiceImpl();
            service.updateUserProfile(userProfile);

            // 重定向到用户信息页面
            response.sendRedirect(request.getContextPath() + "/volunteerInfo");
        } catch (Exception e) {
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
