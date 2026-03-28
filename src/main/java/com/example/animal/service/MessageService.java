package com.example.animal.service;

import com.example.animal.entity.Message;
import java.util.List;

public interface MessageService {
    // 发送消息
    void sendMessage(Integer userId, String content, String type, Integer relatedId);
    // 查询用户消息列表
    List<Message> getUserMessages(Integer userId, String status);

    // 保存消息
    void save(Message message);

    // 统计未读消息数
    int countUnread(Integer userId);

    // 查询用户消息列表
    List<Message> listByUserId(Integer userId);

    // 标记消息为已读
    void markAsRead(Integer id);
}