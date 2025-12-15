package com.yxy.service.impl;

import com.yxy.dao.UserDao;
import com.yxy.po.User;
import com.yxy.service.UserService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;

@Service
@Transactional
public class UserServiceImpl implements UserService {

    @Autowired
    private UserDao userDao;

    @Override
    public User login(String username, String password) {
        User user = userDao.findByUsername(username);
        if (user != null && user.getPassword().equals(password)) {
            return user;
        }
        return null;
    }

    @Override
    public boolean register(User user) {
        // 检查用户名是否已存在
        if (checkUsernameExists(user.getUsername())) {
            return false;
        }
        // 如果提供了邮箱，检查邮箱是否已存在
        if (user.getEmail() != null && !user.getEmail().trim().isEmpty() && checkEmailExists(user.getEmail())) {
            return false;
        }
        int result = userDao.register(user);
        return result > 0;
    }

    @Override
    public User findById(Integer id) {
        return userDao.findById(id);
    }

    @Override
    public User findByUsername(String username) {
        return userDao.findByUsername(username);
    }

    @Override
    public boolean updateUser(User user) {
        int result = userDao.update(user);
        return result > 0;
    }

    @Override
    public boolean checkUsernameExists(String username) {
        User user = userDao.findByUsername(username);
        return user != null;
    }

    @Override
    public boolean checkEmailExists(String email) {
        User user = userDao.findByEmail(email);
        return user != null;
    }

    @Override
    public List<User> findAll() {
        return userDao.findAll();
    }

    @Override
    public boolean deleteUser(Integer id) {
        int result = userDao.deleteById(id);
        return result > 0;
    }
}