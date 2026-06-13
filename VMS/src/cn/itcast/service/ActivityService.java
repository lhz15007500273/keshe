package cn.itcast.service;

import cn.itcast.domain.Activity;
import cn.itcast.domain.PageBean;

import java.util.List;
import java.util.Map;

public interface ActivityService {

    // 根据ID查找活动
    Activity findActivityById(Integer id);

    // 查找所有活动
    List<Activity> findAll();

    // 添加新活动
    void addActivity(Activity activity);

    // 更新活动
    void updateActivity(Activity activity);

    // 根据ID删除单个活动，传入String类型的ID
    void deleteActivity(String id);

    // 根据ID删除单个活动，传入int类型的ID
    void deleteActivityById(int id);


    void delSelectedActivities(String[] ids);

    // 分页查询活动
    PageBean<Activity> findActivityByPage(String currentPage, String rows, Map<String, String[]> condition);

    void delete(int activityId);
}
