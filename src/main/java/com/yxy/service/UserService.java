package com.yxy.service;

import com.yxy.po.User;
import java.util.List;

public interface UserService {
    // 用户登录
    User login(String username, String password);

    // 用户注册
    boolean register(User user);

    // 根据ID查询用户
    User findById(Integer id);

    // 根据用户名查询用户
    User findByUsername(String username);

    // 更新用户信息
    boolean updateUser(User user);

    // 检查用户名是否存在
    boolean checkUsernameExists(String username);

    // 检查邮箱是否存在
    boolean checkEmailExists(String email);

    // 查询所有用户
    List<User> findAll();

    // 删除用户
    boolean deleteUser(Integer id);
}