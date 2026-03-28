package com.example.animal.mapper;

import com.example.animal.entity.Message;
import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Param;

import java.util.List;

@Mapper // 关键：添加@Mapper注解，让MyBatis扫描并生成实现类
public interface MessageMapper {
    // 查询用户的消息列表（按时间倒序）
    List<Message> selectByUserId(@Param("userId") Integer userId, @Param("status") String status);
    // 标记消息为已读
    int updateStatusById(@Param("id") Integer id, @Param("status") String status);

    // 新增消息
    void insert(Message message);

    // 统计用户未读消息数
    int countUnread(Integer userId);

    // 按用户ID查询消息列表
    List<Message> selectByUserId(Integer userId);

    // 更新消息为已读
    void updateReadStatus(Integer id, Integer isRead);
}