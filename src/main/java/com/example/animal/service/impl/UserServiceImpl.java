package com.example.animal.service.impl;

import com.baomidou.mybatisplus.core.conditions.query.QueryWrapper;
import com.example.animal.common.UserRole; // 导入你的角色枚举
import com.example.animal.entity.User;
import com.example.animal.mapper.UserMapper;
import com.example.animal.service.UserService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;

@Service
public class UserServiceImpl implements UserService {

    @Autowired
    private UserMapper userMapper;

    public UserServiceImpl() {
        System.out.println("UserServiceImpl被初始化了");
    }

    @Override
    public User login(String username, String password) {
        List<User> userList = userMapper.selectByUsername(username);
        if (userList == null || userList.isEmpty()) {
            return null;
        }
        if (userList.size() > 1) {
            System.out.println("警告：用户名【" + username + "】存在重复数据！");
            return null;
        }
        User dbUser = userList.get(0);
        if (!password.trim().equals(dbUser.getPassword().trim())) {
            return null;
        }
        return dbUser;
    }

    @Override
    public boolean register(User user) {
        // 1. 先校验用户名是否已存在
        if (checkUsernameExist(user.getUsername())) {
            return false;
        }

        // 2. 处理用户角色（核心修改）
        String inputRole = user.getUserRole();
        UserRole validRole;

        // 2.1 前端没传角色→默认设为「游客（guest）」
        if (inputRole == null || inputRole.trim().isEmpty()) {
            validRole = UserRole.GUEST;
        }
        // 2.2 前端传了角色→校验是否是合法角色（必须在UserRole枚举中存在）
        else {
            validRole = UserRole.fromCode(inputRole);
            // 非法角色→注册失败
            if (validRole == null) {
                System.out.println("注册失败：角色「" + inputRole + "」不合法");
                return false;
            }
        }

        // 2.3 把合法角色的code赋值给user（避免硬编码）
        user.setUserRole(validRole.getCode());

        // 3. 插入数据库
        return userMapper.insert(user) > 0;
    }

    @Override
    public boolean checkUsernameExist(String username) {
        QueryWrapper<User> wrapper = new QueryWrapper<>();
        wrapper.eq("username", username);
        long count = userMapper.selectCount(wrapper);
        return count > 0;
    }
}