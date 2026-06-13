package cn.itcast.service;

import cn.itcast.domain.Signup;
import java.util.List;

public interface SignupService {
    List<Signup> findSignupsByUsername(String username);
}
