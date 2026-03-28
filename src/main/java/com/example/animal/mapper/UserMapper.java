package com.example.animal.mapper;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.example.animal.entity.User;
import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Select;

import java.util.List;

@Mapper
public interface UserMapper extends BaseMapper<User> {
    // 根据用户名查询用户
    // 修复：改用List接收，避免selectOne触发TooManyResultsException
    @Select("SELECT id, username, password, user_role FROM user WHERE username = #{username}")
    List<User> selectByUsername(String username);
    // 按手机号查询用户（查重）
    User selectByPhone(String phone);
    int insertUser(User user);
}