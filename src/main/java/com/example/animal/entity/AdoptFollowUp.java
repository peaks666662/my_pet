package com.example.animal.entity;

import com.baomidou.mybatisplus.annotation.TableField;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.Data;
import java.util.Date;

/**
 * 领养回访记录实体类
 * 用于记录领养后的回访情况（1周/1月/3月等）
 */
@Data
@TableName("adopt_follow_up")
public class AdoptFollowUp {
    private Integer id;                 // 回访ID（主键）
    private Integer adoptApplyId;       // 关联领养申请ID
    private Integer animalId;           // 动物ID
    private Integer userId;             // 领养人ID
    
    private String followUpType;        // 回访类型：ONE_WEEK/ONE_MONTH/THREE_MONTH/CUSTOM
    private Date scheduledDate;         // 计划回访日期
    private Date actualDate;            // 实际回访日期
    private String followUpStatus;      // 回访状态：PENDING/COMPLETED/OVERDUE
    
    // 回访结果
    private String healthStatus;        // 动物健康状况：GOOD/NORMAL/POOR
    private String feedingStatus;       // 饲养情况：EXCELLENT/GOOD/NORMAL/POOR
    private String livingEnvironment;   // 居住环境描述
    private String followUpNote;        // 回访备注
    private String photoPath;           // 回访照片路径（可上传多张，逗号分隔）
    
    private Integer operatorId;         // 操作人ID（回访执行人）
    private Date createTime;            // 创建时间
    private Date updateTime;            // 更新时间

    // 关联信息
    @TableField(exist = false)
    private AdoptApply adoptApply;      // 领养申请信息
    @TableField(exist = false)
    private User adopter;               // 领养人信息
    @TableField(exist = false)
    private Animal animal;              // 动物信息
    @TableField(exist = false)
    private User operator;              // 操作人信息
}
