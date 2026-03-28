package com.example.animal.entity;

import com.baomidou.mybatisplus.annotation.TableField;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.Data;
import java.util.Date;

/**
 * 状态变更日志实体类
 * 用于自动记录动物状态的变更（待领养→已领养、健康→生病等）
 */
@Data
@TableName("status_change_log")
public class StatusChangeLog {
    private Integer id;                 // 日志ID（主键）
    private Integer animalId;           // 动物ID
    
    private String changeType;          // 变更类型：ADOPT_STATUS/HEALTH_STATUS/LOCATION/OTHER
                                        // 领养状态/健康状态/位置变更/其他
    
    private String fieldName;           // 变更字段名（如：adopt_status, health_status）
    private String oldValue;            // 变更前的值
    private String newValue;            // 变更后的值
    private String changeReason;        // 变更原因
    
    private Integer operatorId;         // 操作人ID
    private String operatorName;        // 操作人姓名（冗余存储，方便查询）
    private String operatorRole;        // 操作人角色
    private String operatorIp;          // 操作人IP地址
    
    private Date changeTime;            // 变更时间
    private String remark;              // 备注

    // 关联信息
    @TableField(exist = false)
    private Animal animal;              // 动物信息
    @TableField(exist = false)
    private User operator;              // 操作人信息
}
