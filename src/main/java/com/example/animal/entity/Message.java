package com.example.animal.entity;

import com.baomidou.mybatisplus.annotation.TableName;
import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import lombok.Data;


import java.util.Date;

@Data
@TableName("message")
public class Message {
    private Integer id;
    private Integer userId;       // 接收消息的用户ID
    private String content;       // 消息内容
    private String type;          // 消息类型：adopt_audit（领养审核）、visit_plan（回访计划）
    private Integer relatedId;    // 关联ID（领养申请ID/回访计划ID）
    private String status;        // 状态：unread（未读）、read（已读）
    private Date createTime;      // 创建时间
}
