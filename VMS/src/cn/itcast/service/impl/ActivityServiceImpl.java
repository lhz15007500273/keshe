package cn.itcast.service.impl;

import cn.itcast.dao.ActivityDao;
import cn.itcast.dao.impl.ActivityDaoImpl;
import cn.itcast.domain.Activity;
import cn.itcast.domain.PageBean;
import cn.itcast.service.ActivityService;

import java.util.List;
import java.util.Map;

public class ActivityServiceImpl implements ActivityService {

    private final ActivityDao activityDao = new ActivityDaoImpl();

    @Override
    public Activity findActivityById(Integer id) {
        return activityDao.findById(id);
    }

    @Override
    public List<Activity> findAll() {
        return activityDao.findAll();
    }

    @Override
    public void addActivity(Activity activity) {
        activityDao.add(activity);
    }

    @Override
    public void updateActivity(Activity activity) {
        activityDao.update(activity);
    }

    @Override
    public void deleteActivity(String id) {
        if (id != null && !id.isEmpty()) {
            int activityId = Integer.parseInt(id);  // 将 String 转换为 int
            activityDao.delete(activityId);
        }
    }

    @Override
    public void deleteActivityById(int id) {
        activityDao.delete(id);
    }

    @Override
    public void delSelectedActivities(String[] ids) {
        if (ids != null && ids.length > 0) {
            for (String id : ids) {
                deleteActivity(id);  // 调用 deleteActivity(String id)
            }
        }
    }

    @Override
    public PageBean<Activity> findActivityByPage(String currentPage, String rows, Map<String, String[]> condition) {
        int page = 1;  // 默认当前页为1
        int rowCount = 5;  // 默认每页显示5条记录

        try {
            page = Integer.parseInt(currentPage);
            if (page <= 0) {
                page = 1;
            }
        } catch (NumberFormatException e) {
            page = 1;
        }

        try {
            rowCount = Integer.parseInt(rows);
        } catch (NumberFormatException e) {
            rowCount = 5;
        }

        PageBean<Activity> pb = new PageBean<>();
        pb.setCurrentPage(page);
        pb.setRows(rowCount);

        int totalCount = activityDao.findTotalCount(condition);
        pb.setTotalCount(totalCount);

        int start = (page - 1) * rowCount;
        List<Activity> list = activityDao.findByPage(start, rowCount, condition);
        pb.setList(list);

        int totalPage = (int) Math.ceil((double) totalCount / rowCount);
        pb.setTotalPage(totalPage);

        return pb;
    }

    @Override
    public void delete(int activityId) {
        activityDao.delete(activityId);
    }
}
