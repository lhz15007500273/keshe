package cn.itcast.dao;

import cn.itcast.domain.Volunteer;

import java.util.List;
import java.util.Map;

/**
 * 用户操作的DAO
 */
public interface VolunteerDao {


    public List<Volunteer> findAll();

    //Student findUserByUsernameAndPassword(String username, String password);

    void add(Volunteer volunteer);

    void delete(int id);

    Volunteer findById(int i);

    void update(Volunteer volunteer);

    /**
     * 查询总记录数
     * @return
     * @param condition
     */
    int findTotalCount(Map<String, String[]> condition);

    /**
     * 分页查询每页记录
     * @param start
     * @param rows
     * @param condition
     * @return
     */
    List<Volunteer> findByPage(int start, int rows, Map<String, String[]> condition);
}
