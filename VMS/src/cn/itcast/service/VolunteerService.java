package cn.itcast.service;

import cn.itcast.domain.PageBean;
import cn.itcast.domain.Volunteer;

import java.util.List;
import java.util.Map;

/**
 * 用户管理的业务接口
 */
public interface VolunteerService {

    /**
     * 查询所有用户信息
     * @return
     */
    List<Volunteer> findAll();

    /**
     * 保存User
     * @param volunteer
     */
    void addUser(Volunteer volunteer);

    /**
     * 根据id删除User
     * @param id
     */
    void deleteUser(String id);

    /**
     * 根据id查询
     * @param id
     * @return
     */
    Volunteer findUserById(String id);

    /**
     * 修改用户信息
     * @param volunteer
     */
    void updateUser(Volunteer volunteer);

    /**
     * 批量删除用户
     * @param ids
     */
    void delSelectedUser(String[] ids);

    /**
     * 分页条件查询
     * @param currentPage
     * @param rows
     * @param condition
     * @return
     */
    PageBean<Volunteer> findUserByPage(String currentPage, String rows, Map<String, String[]> condition);

    /**
     * 分页条件查询志愿者
     * @param currentPageStr
     * @param rowsStr
     * @param condition
     * @return
     */
    PageBean<Volunteer> findVolunteerByPage(String currentPageStr, String rowsStr, Map<String, String[]> condition);
}
