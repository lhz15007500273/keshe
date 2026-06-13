package cn.itcast.dao;

import cn.itcast.domain.Signup;

import java.util.List;

public interface SignupDao {
    // 保存报名信息的方法
    void save(Signup signup);

    List<Signup> getSignupByActivityId(int activityId);

}
