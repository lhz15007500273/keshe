package cn.itcast.dao.impl;

import cn.itcast.domain.Signup;
import cn.itcast.util.JDBCUtils;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class SignupDAO {

    /**
     * 搜索报名信息，支持模糊查询
     *
     * @param activityId 活动ID
     * @param username   用户名（可选，模糊查询）
     * @param realname   姓名（可选，模糊查询）
     * @param organization 所属机构（可选，模糊查询）
     * @return 报名信息列表
     */
    public static List<Signup> searchSignup(int activityId, String username, String realname, String organization) {
        List<Signup> signupList = new ArrayList<>();
        String sql = "SELECT * FROM signup WHERE activity_id = ?";

        // 动态拼接SQL，根据非空条件增加查询约束
        if (username != null && !username.isEmpty()) {
            sql += " AND username LIKE ?";
        }
        if (realname != null && !realname.isEmpty()) {
            sql += " AND realname LIKE ?";
        }
        if (organization != null && !organization.isEmpty()) {
            sql += " AND organization LIKE ?";
        }

        try (Connection conn = JDBCUtils.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            // 设置查询参数
            ps.setInt(1, activityId);
            int index = 2;
            if (username != null && !username.isEmpty()) {
                ps.setString(index++, "%" + username + "%");  // 模糊匹配用户名
            }
            if (realname != null && !realname.isEmpty()) {
                ps.setString(index++, "%" + realname + "%");  // 模糊匹配姓名
            }
            if (organization != null && !organization.isEmpty()) {
                ps.setString(index++, "%" + organization + "%");  // 模糊匹配机构
            }

            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                Signup signup = new Signup();
                signup.setUsername(rs.getString("username"));
                signup.setRealname(rs.getString("realname"));
                signup.setOrganization(rs.getString("organization"));
                signup.setPhone(rs.getString("phone"));
                signup.setStatus(rs.getString("status"));
                signupList.add(signup);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return signupList;
    }

    public static List<Signup> getSignupByActivityId(int activityId) {
        return searchSignup(activityId, null, null, null);
    }


}
