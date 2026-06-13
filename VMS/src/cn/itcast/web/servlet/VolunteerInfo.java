package cn.itcast.web.servlet;

import cn.itcast.util.JDBCUtils;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

@WebServlet("/volunteerInfo")
public class VolunteerInfo extends HttpServlet {

    @Override
    public void init() {
        new JDBCUtils();
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        // 获取当前用户的会话
        HttpSession session = request.getSession();
        String username = (String) session.getAttribute("username"); // 使用存储在会话中的用户名

        try (Connection connection = JDBCUtils.getConnection()) {
            String sql = "SELECT vi.username, vi.fname, vi.organization, vi.volunteer_id, vi.status, vi.rdate, " +
                    "up.a_number, up.v_type, up.real_name, up.gender, up.dob, up.ethnicity, " +
                    "up.id_type, up.id_number, up.phone, up.email, up.address, up.residential_address, " +
                    "up.education, up.political_status " +
                    "FROM volunteer_info vi " +
                    "JOIN user_profiles up ON vi.username = up.a_number " +
                    "WHERE vi.username = ?";
            PreparedStatement statement = connection.prepareStatement(sql);
            statement.setString(1, username); // 使用当前登录用户的用户名作为查询条件
            ResultSet resultSet = statement.executeQuery();

            if (resultSet.next()) {
                // 设置请求属性
                request.setAttribute("username", resultSet.getString("username"));
                request.setAttribute("fname", resultSet.getString("fname"));
                request.setAttribute("organization", resultSet.getString("organization"));
                request.setAttribute("volunteer_id", resultSet.getString("volunteer_id"));
                request.setAttribute("status", resultSet.getString("status"));
                request.setAttribute("rdate", resultSet.getString("rdate"));
                request.setAttribute("a_number", resultSet.getString("a_number"));
                request.setAttribute("v_type", resultSet.getString("v_type"));
                request.setAttribute("real_name", resultSet.getString("real_name"));
                request.setAttribute("gender", resultSet.getString("gender"));
                request.setAttribute("dob", resultSet.getString("dob"));
                request.setAttribute("ethnicity", resultSet.getString("ethnicity"));
                request.setAttribute("id_type", resultSet.getString("id_type"));
                request.setAttribute("id_number", resultSet.getString("id_number"));
                request.setAttribute("phone", resultSet.getString("phone"));
                request.setAttribute("email", resultSet.getString("email"));
                request.setAttribute("address", resultSet.getString("address"));
                request.setAttribute("residential_address", resultSet.getString("residential_address"));
                request.setAttribute("education", resultSet.getString("education"));
                request.setAttribute("political_status", resultSet.getString("political_status"));
            } else {
                // 如果没有找到用户信息
                request.setAttribute("error", "没有找到用户信息");
            }
        } catch (SQLException e) {
            e.printStackTrace();
            request.setAttribute("error", "数据库连接失败或查询出错");
        }
        // 转发到 JSP 页面
        request.getRequestDispatcher("/me.jsp").forward(request, response);
    }
}
