package cn.itcast.service.impl;

import cn.itcast.dao.VolunteerDao;
import cn.itcast.dao.impl.VolunteerDaoImpl;
import cn.itcast.domain.PageBean;
import cn.itcast.domain.Volunteer;
import cn.itcast.service.VolunteerService;

import java.util.List;
import java.util.Map;

public class VolunteerServiceImpl implements VolunteerService {
    // 使用正确的 VolunteerDao 实例
    private VolunteerDao volunteerDao = new VolunteerDaoImpl();

    @Override
    public List<Volunteer> findAll() {
        // 调用Dao完成查询
        return volunteerDao.findAll();
    }

    @Override
    public void addUser(Volunteer volunteer) {
        volunteerDao.add(volunteer);
    }

    @Override
    public void deleteUser(String id) {
        volunteerDao.delete(Integer.parseInt(id));
    }

    @Override
    public Volunteer findUserById(String id) {
        return volunteerDao.findById(Integer.parseInt(id));
    }

    @Override
    public void updateUser(Volunteer volunteer) {
        volunteerDao.update(volunteer);
    }

    @Override
    public void delSelectedUser(String[] ids) {
        if (ids != null && ids.length > 0) {
            for (String id : ids) {
                volunteerDao.delete(Integer.parseInt(id));
            }
        }
    }

    @Override
    public PageBean<Volunteer> findUserByPage(String currentPageStr, String rowsStr, Map<String, String[]> condition) {
        int currentPage = Integer.parseInt(currentPageStr);
        int rows = Integer.parseInt(rowsStr);

        PageBean<Volunteer> pb = new PageBean<>();
        pb.setCurrentPage(currentPage);
        pb.setRows(rows);

        // 1. 查询总记录数
        int totalCount = volunteerDao.findTotalCount(condition);
        pb.setTotalCount(totalCount);

        // 2. 查询当前页记录的数据
        int start = (currentPage - 1) * rows;
        List<Volunteer> list = volunteerDao.findByPage(start, rows, condition);
        pb.setList(list);

        // 3. 计算总页码
        int totalPage = (totalCount % rows == 0) ? (totalCount / rows) : (totalCount / rows + 1);
        pb.setTotalPage(totalPage);

        return pb;
    }

    @Override
    public PageBean<Volunteer> findVolunteerByPage(String currentPageStr, String rowsStr, Map<String, String[]> condition) {
        return findUserByPage(currentPageStr, rowsStr, condition);
    }
}
