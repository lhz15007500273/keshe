package cn.itcast.dao;

import cn.itcast.domain.Activity;

import java.util.List;
import java.util.Map;

public interface ActivityDao {

    // 根据ID查找活动
    Activity findById(int id);

    // 查找所有活动
    List<Activity> findAll();

    // 添加活动
    void add(Activity activity);

    // 更新活动
    void update(Activity activity);

    // 根据ID删除活动
    void delete(int id);

    // 查询满足条件的活动总数
    int findTotalCount(Map<String, String[]> condition);

    // 分页查询活动
    List<Activity> findByPage(int start, int rows, Map<String, String[]> condition);
}
