package cn.itcast.web.servlet;

import cn.itcast.domain.Activity;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

@WebServlet("/myActivityServlet")
public class MyActivityServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String username = (String) request.getSession().getAttribute("username");  // 获取当前用户的用户名
        System.out.println("Current user: " + username); // 输出当前用户

        String dbUrl = "jdbc:mysql:///vms?useUnicode=true&characterEncoding=utf8&serverTimezone=GMT%2B8";  // 修改为你的数据库信息
        String dbUser = "root";
        String dbPassword = "123456";

        List<Activity> activities = new ArrayList<>();
        try (Connection conn = DriverManager.getConnection(dbUrl, dbUser, dbPassword)) {
            // 1. 查询用户报名的所有活动ID
            String querySignup = "SELECT activity_id FROM signup WHERE username = ?";
            try (PreparedStatement stmtSignup = conn.prepareStatement(querySignup)) {
                stmtSignup.setString(1, username);
                ResultSet rsSignup = stmtSignup.executeQuery();

                // 输出查询到的 activity_id
                System.out.println("Activity IDs for user " + username + ":");
                while (rsSignup.next()) {
                    int activityId = rsSignup.getInt("activity_id");
                    System.out.println("Found activity_id: " + activityId); // 输出 activity_id

                    // 2. 查询对应的活动详情
                    String queryActivity = "SELECT * FROM activity WHERE id = ?";
                    try (PreparedStatement stmtActivity = conn.prepareStatement(queryActivity)) {
                        stmtActivity.setInt(1, activityId);
                        ResultSet rsActivity = stmtActivity.executeQuery();

                        // Check if activity exists
                        if (rsActivity.next()) {
                            // 将查询到的活动数据存入Activity对象并加入列表
                            Activity activity = new Activity(
                                    rsActivity.getInt("id"),
                                    rsActivity.getString("name"),
                                    rsActivity.getString("organization"),
                                    rsActivity.getString("theme"),
                                    rsActivity.getInt("count"),
                                    rsActivity.getInt("rcount"),
                                    rsActivity.getTimestamp("date"),
                                    rsActivity.getInt("time")
                            );
                            activities.add(activity);

                            // 输出活动的详细信息
                            System.out.println("Activity details for activity_id " + activityId + ":");
                            System.out.println("Name: " + activity.getName());
                            System.out.println("Organization: " + activity.getOrganization());
                            System.out.println("Theme: " + activity.getTheme());
                            System.out.println("Count: " + activity.getCount());
                            System.out.println("Registered Count: " + activity.getRcount());
                            System.out.println("Date: " + activity.getDate());
                            System.out.println("Time: " + activity.getTime());
                        } else {
                            System.out.println("No activity found for activity_id: " + activityId); // 如果没有找到活动
                        }
                    }
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
            request.setAttribute("errorMessage", "Error retrieving activities: " + e.getMessage());
        }

        // 将活动列表存入请求对象并转发给JSP页面
        request.setAttribute("activities", activities);
        request.getRequestDispatcher("/myactivity.jsp").forward(request, response);
    }
}
