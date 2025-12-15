package com.yxy.dao;

import com.yxy.po.User;
import org.apache.ibatis.annotations.Param;
import java.util.List;

public interface UserDao {
    // 根据用户名查询用户
    User findByUsername(@Param("username") String username);

    // 根据邮箱查询用户
    User findByEmail(@Param("email") String email);

    // 根据ID查询用户
    User findById(@Param("id") Integer id);

    // 注册新用户
    int register(User user);

    // 更新用户信息
    int update(User user);

    // 查询所有用户
    List<User> findAll();

    // 删除用户
    int deleteById(@Param("id") Integer id);
}