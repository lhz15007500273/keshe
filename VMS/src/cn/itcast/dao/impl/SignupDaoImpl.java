package cn.itcast.dao.impl;

import cn.itcast.dao.SignupDao;
import cn.itcast.domain.Signup;
import cn.itcast.util.JDBCUtils;
import org.springframework.jdbc.core.JdbcTemplate;

import java.util.List;

public class SignupDaoImpl implements SignupDao {
    private JdbcTemplate jdbcTemplate;

    public SignupDaoImpl() {
        this.jdbcTemplate = new JdbcTemplate(JDBCUtils.getDataSource());
    }

    @Override
    public void save(Signup signup) {
        String sql = "INSERT INTO signup (activity_id, username, realname, organization, phone, status) VALUES (?, ?, ?, ?, ?, ?)";
        jdbcTemplate.update(sql, signup.getActivityId(), signup.getUsername(), signup.getRealname(),
                signup.getOrganization(), signup.getPhone(), signup.getStatus());
    }

    /**
     * @param activityId
     * @return
     */
    @Override
    public List<Signup> getSignupByActivityId(int activityId) {
        return null;
    }

}

