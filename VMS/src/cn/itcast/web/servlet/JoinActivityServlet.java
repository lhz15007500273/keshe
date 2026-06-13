package cn.itcast.web.servlet;

import cn.itcast.dao.ActivityDao;
import cn.itcast.dao.impl.ActivityDaoImpl;
import cn.itcast.domain.Activity;
import cn.itcast.util.JDBCUtils;
import org.springframework.jdbc.core.JdbcTemplate;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
@WebServlet("/joinActivityServlet")
public class JoinActivityServlet extends HttpServlet {
    private final ActivityDao activityDao = new ActivityDaoImpl();
    private final JdbcTemplate jdbcTemplate = new JdbcTemplate(JDBCUtils.getDataSource());

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        response.setContentType("application/json;charset=UTF-8");

        // 获取请求参数
        String activityIdParam = request.getParameter("activityId");
        String username = request.getParameter("username");
        String realname = request.getParameter("realname");
        String organization = request.getParameter("organization");
        String phone = request.getParameter("phone");
        String status = request.getParameter("status");

        // 校验所有字段是否为空
        if (isAnyEmpty(activityIdParam, username, realname, organization, phone, status)) {
            response.getWriter().write("{\"error\": \"所有报名信息均为必填项\"}");
            return;
        }

        int activityId;
        try {
            activityId = Integer.parseInt(activityIdParam);
        } catch (NumberFormatException e) {
            response.getWriter().write("{\"error\": \"活动ID格式不正确\"}");
            return;
        }

        // 检查用户是否已报名该活动
        if (isUserAlreadyRegistered(username, activityId)) {
            response.getWriter().write("{\"error\": \"该用户已报名该活动\"}");
            return;
        }

        // 查找活动并检查人数
        Activity activity = activityDao.findById(activityId);
        if (activity == null) {
            response.getWriter().write("{\"error\": \"未找到该活动\"}");
            return;
        }
        if (activity.getRcount() >= activity.getCount()) {
            response.getWriter().write("{\"error\": \"报名失败，活动人数已满\"}");
            return;
        }

        try {
            // 使用事务处理报名和人数更新
            boolean success = registerActivity(activityId, username, realname, organization, phone, status);
            if (success) {
                response.getWriter().write("{\"success\": \"报名成功\"}");
            } else {
                response.getWriter().write("{\"error\": \"报名失败，请重试\"}");
            }
        } catch (SQLException e) {
            e.printStackTrace();
            response.getWriter().write("{\"error\": \"系统错误，请稍后重试\"}");
        }
    }

    // 校验参数是否为空
    private boolean isAnyEmpty(String... params) {
        for (String param : params) {
            if (param == null || param.trim().isEmpty()) {
                return true;
            }
        }
        return false;
    }

    // 检查用户是否已报名该活动
    private boolean isUserAlreadyRegistered(String username, int activityId) {
        String sql = "SELECT COUNT(*) FROM signup WHERE username = ? AND activity_id = ?";
        try (Connection conn = JDBCUtils.getDataSource().getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            pstmt.setString(1, username);
            pstmt.setInt(2, activityId);
            ResultSet rs = pstmt.executeQuery();
            return rs.next() && rs.getInt(1) > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    // 使用事务处理报名逻辑
    private boolean registerActivity(int activityId, String username, String realname, String organization, String phone, String status) throws SQLException {
        try (Connection conn = JDBCUtils.getDataSource().getConnection()) {
            conn.setAutoCommit(false);

            String insertSql = "INSERT INTO signup (activity_id, username, realname, organization, phone, status) VALUES (?, ?, ?, ?, ?, ?)";
            try (PreparedStatement insertStmt = conn.prepareStatement(insertSql)) {
                insertStmt.setInt(1, activityId);
                insertStmt.setString(2, username);
                insertStmt.setString(3, realname);
                insertStmt.setString(4, organization);
                insertStmt.setString(5, phone);
                insertStmt.setString(6, status);
                insertStmt.executeUpdate();
            }

            // 更新活动报名人数
            String updateSql = "UPDATE activity SET rcount = (SELECT COUNT(*) FROM signup WHERE activity_id = ?) WHERE id = ?";
            try (PreparedStatement updateStmt = conn.prepareStatement(updateSql)) {
                updateStmt.setInt(1, activityId);
                updateStmt.setInt(2, activityId);
                updateStmt.executeUpdate();
            }

            conn.commit();
            return true;
        } catch (SQLException e) {
            throw e; // 由上层捕获，回滚事务
        }
    }
}
