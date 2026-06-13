package cn.itcast.dao.impl;

import cn.itcast.dao.ActivityDao;
import cn.itcast.domain.Activity;
import cn.itcast.util.JDBCUtils;
import org.springframework.jdbc.core.BeanPropertyRowMapper;
import org.springframework.jdbc.core.JdbcTemplate;

import java.util.ArrayList;
import java.util.List;
import java.util.Map;

public class ActivityDaoImpl implements ActivityDao {

    private final JdbcTemplate template = new JdbcTemplate(JDBCUtils.getDataSource());


    @Override
    public List<Activity> findAll() {
        String sql = "SELECT * FROM activity";
        return template.query(sql, new BeanPropertyRowMapper<>(Activity.class));
    }

    @Override
    public void add(Activity activity) {
        String sql = "INSERT INTO activity (name, organization, theme, count, rcount, date, time) VALUES (?, ?, ?, ?, ?, ?, ?)";
        template.update(sql, activity.getName(), activity.getOrganization(), activity.getTheme(), activity.getCount(),
                activity.getRcount(), activity.getDate(), activity.getTime());
    }

    @Override
    public void delete(int id) {
        String sql = "DELETE FROM activity WHERE id = ?";
        template.update(sql, id);
    }

    @Override
    public Activity findById(int id) {
        String sql = "SELECT * FROM activity WHERE id = ?";
        return template.queryForObject(sql, new BeanPropertyRowMapper<>(Activity.class), id);
    }

    @Override
    public void update(Activity activity) {
        String sql = "UPDATE activity SET name = ?, organization = ?, theme = ?, count = ?, rcount = ?, date = ?, time = ? WHERE id = ?";
        template.update(sql, activity.getName(), activity.getOrganization(), activity.getTheme(), activity.getCount(),
                activity.getRcount(), activity.getDate(), activity.getTime(), activity.getId());
    }

    @Override
    public int findTotalCount(Map<String, String[]> condition) {
        StringBuilder sql = new StringBuilder("SELECT COUNT(*) FROM activity WHERE 1 = 1");
        List<Object> params = new ArrayList<>();

        // 遍历条件 Map，根据条件拼接 SQL 并添加参数
        for (String key : condition.keySet()) {
            if ("currentPage".equals(key) || "rows".equals(key)) {
                continue;
            }
            String value = condition.get(key)[0];
            if (value != null && !value.isEmpty()) {
                sql.append(" AND ").append(key).append(" LIKE ?");
                params.add("%" + value + "%");
            }
        }

        return template.queryForObject(sql.toString(), Integer.class, params.toArray());
    }

    @Override
    public List<Activity> findByPage(int start, int rows, Map<String, String[]> condition) {
        StringBuilder sql = new StringBuilder("SELECT * FROM activity WHERE 1 = 1");
        List<Object> params = new ArrayList<>();

        // 根据条件拼接 SQL 并添加参数
        for (String key : condition.keySet()) {
            if ("currentPage".equals(key) || "rows".equals(key)) {
                continue;
            }
            String value = condition.get(key)[0];
            if (value != null && !value.isEmpty()) {
                sql.append(" AND ").append(key).append(" LIKE ?");
                params.add("%" + value + "%");
            }
        }

        // 添加分页查询参数
        sql.append(" LIMIT ?, ?");
        params.add(start);
        params.add(rows);

        return template.query(sql.toString(), new BeanPropertyRowMapper<>(Activity.class), params.toArray());
    }


}
