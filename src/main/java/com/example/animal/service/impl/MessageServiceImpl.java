package com.example.animal.service.impl;

import com.example.animal.entity.Message;
import com.example.animal.mapper.MessageMapper;
import com.example.animal.service.MessageService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.Date;
import java.util.List;

@Service // 关键：添加@Service注解，让Spring识别为服务Bean
public class MessageServiceImpl implements MessageService {

    @Autowired
    private MessageMapper messageMapper; // 现在MessageMapper已定义，可正常注入

    @Override
    public void sendMessage(Integer userId, String content, String type, Integer relatedId) {
        Message message = new Message();
        message.setUserId(userId);
        message.setContent(content);
        message.setType(type);
        message.setRelatedId(relatedId);
        message.setStatus("unread");
        message.setCreateTime(new Date());
        this.save(message);
    }

    @Override
    public List<Message> getUserMessages(Integer userId, String status) {
        return messageMapper.selectByUserId(userId, status);
    }
    
    @Override
    public void save(Message message) {
        messageMapper.insert(message); // 调用MessageMapper的insert方法
    }

    @Override
    public int countUnread(Integer userId) {
        return messageMapper.countUnread(userId); // 调用统计未读方法
    }

    @Override
    public List<Message> listByUserId(Integer userId) {
        return messageMapper.selectByUserId(userId); // 调用查询用户消息方法
    }

    @Override
    public void markAsRead(Integer id) {
        messageMapper.updateReadStatus(id, 1); // 1表示已读，调用更新状态方法
    }
}