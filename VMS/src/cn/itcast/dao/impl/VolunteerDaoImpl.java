package cn.itcast.dao.impl;

import cn.itcast.dao.VolunteerDao;
import cn.itcast.domain.Volunteer;
import cn.itcast.util.JDBCUtils;
import org.springframework.jdbc.core.BeanPropertyRowMapper;
import org.springframework.jdbc.core.JdbcTemplate;

import java.util.ArrayList;
import java.util.List;
import java.util.Map;
import java.util.Set;

public class VolunteerDaoImpl implements VolunteerDao {

    private final JdbcTemplate template = new JdbcTemplate(JDBCUtils.getDataSource());

    @Override
    public List<Volunteer> findAll() {
        //使用JDBC操作数据库...
        //1.定义sql
        String sql = "select * from volunteer";

        return template.query(sql, new BeanPropertyRowMapper<>(Volunteer.class));
    }



    @Override
    public void add(Volunteer volunteer) {
        //1.定义sql
        String sql = "insert into volunteer values(null,?,?,?,?,?)";
        //2.执行sql
        template.update(sql, volunteer.getName(), volunteer.getGender(), volunteer.getAddress(), volunteer.getPhone(), volunteer.getOrganization());
    }

    @Override
    public void delete(int id) {
        //1.定义sql
        String sql = "delete from volunteer where id = ?";
        //2.执行sql
        template.update(sql, id);
    }

    @Override
    public Volunteer findById(int id) {
        String sql = "select * from volunteer where id = ?";
        return template.queryForObject(sql, new BeanPropertyRowMapper<>(Volunteer.class), id);
    }

    @Override
    public void update(Volunteer volunteer) {
        String sql = "update volunteer set name = ?,gender = ?  , address = ? , phone = ?, organization = ? where id = ?";
        template.update(sql, volunteer.getName(), volunteer.getGender(), volunteer.getAddress(), volunteer.getPhone(), volunteer.getOrganization(), volunteer.getId());
    }

    @Override
    public int findTotalCount(Map<String, String[]> condition) {
        //1.定义模板初始化sql
        String sql = "select count(*) from volunteer where 1 = 1 ";
        StringBuilder sb = new StringBuilder(sql);
        //2.遍历map
        Set<String> keySet = condition.keySet();
        //定义参数的集合
        List<Object> params = new ArrayList<Object>();
        for (String key : keySet) {

            //排除分页条件参数
            if("currentPage".equals(key) || "rows".equals(key)){
                continue;
            }

            //获取value
            String value = condition.get(key)[0];
            //判断value是否有值
            if(value != null && !"".equals(value)){
                //有值
                sb.append(" and "+key+" like ? ");
                params.add("%"+value+"%");//？条件的值
            }
        }
        System.out.println(sb.toString());
        System.out.println(params);

        return template.queryForObject(sb.toString(),Integer.class,params.toArray());
    }

    @Override
    public List<Volunteer> findByPage(int start, int rows, Map<String, String[]> condition) {
        String sql = "select * from volunteer  where 1 = 1 ";

        StringBuilder sb = new StringBuilder(sql);
        //2.遍历map
        Set<String> keySet = condition.keySet();
        //定义参数的集合
        List<Object> params = new ArrayList<Object>();
        for (String key : keySet) {

            //排除分页条件参数
            if("currentPage".equals(key) || "rows".equals(key)){
                continue;
            }

            //获取value
            String value = condition.get(key)[0];
            //判断value是否有值
            if(value != null && !"".equals(value)){
                //有值
                sb.append(" and "+key+" like ? ");
                params.add("%"+value+"%");//？条件的值
            }
        }

        //添加分页查询
        sb.append(" limit ?,? ");
        //添加分页查询参数值
        params.add(start);
        params.add(rows);
        sql = sb.toString();
        System.out.println(sql);
        System.out.println(params);

        return template.query(sql, new BeanPropertyRowMapper<>(Volunteer.class),params.toArray());
    }
}

