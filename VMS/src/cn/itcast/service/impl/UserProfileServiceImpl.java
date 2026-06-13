package cn.itcast.service.impl;

import cn.itcast.domain.UserProfile;
import cn.itcast.service.UserProfileService;
import cn.itcast.util.JDBCUtils;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.SQLException;

public class UserProfileServiceImpl implements UserProfileService {

    @Override
    public void updateUserProfile(UserProfile userProfile) throws Exception {
        String sql = "UPDATE user_profiles SET v_type = ?, real_name = ?, gender = ?, dob = ?, ethnicity = ?, " +
                "id_type = ?, id_number = ?, phone = ?, email = ?, address = ?, " +
                "residential_address = ?, education = ?, political_status = ? WHERE a_number = ?";

        try (Connection conn = JDBCUtils.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {

            pstmt.setString(1, userProfile.getV_type());
            pstmt.setString(2, userProfile.getReal_name());
            pstmt.setString(3, userProfile.getGender());
            pstmt.setDate(4, new java.sql.Date(userProfile.getDob().getTime()));
            pstmt.setString(5, userProfile.getEthnicity());
            pstmt.setString(6, userProfile.getId_type());
            pstmt.setString(7, userProfile.getId_number());
            pstmt.setString(8, userProfile.getPhone());
            pstmt.setString(9, userProfile.getEmail());
            pstmt.setString(10, userProfile.getAddress());
            pstmt.setString(11, userProfile.getResidential_address());
            pstmt.setString(12, userProfile.getEducation());
            pstmt.setString(13, userProfile.getPolitical_status());
            pstmt.setString(14, userProfile.getA_number());

            pstmt.executeUpdate();
        } catch (SQLException e) {
            e.printStackTrace();
            throw new Exception("更新用户信息失败", e);
        }
    }
}
