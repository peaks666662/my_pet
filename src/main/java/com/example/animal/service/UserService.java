package com.example.animal.service;

import com.example.animal.entity.User;

public interface UserService {
    // 用户登录
    User login(String username, String password);

    // 用户注册
    boolean register(User user);
    boolean checkUsernameExist(String username);

}