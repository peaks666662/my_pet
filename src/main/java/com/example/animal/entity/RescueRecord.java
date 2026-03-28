package com.example.animal.entity;

import com.baomidou.mybatisplus.annotation.TableField;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.Data;
import java.util.Date;

/**
 * 救助记录实体类
 * 用于记录动物的救助过程（发现人、发现地点、救助过程等）
 */
@Data
@TableName("rescue_record")
public class RescueRecord {
    private Integer id;                 // 救助记录ID（主键）
    private Integer animalId;           // 动物ID（救助后录入系统的动物）
    
    // 发现信息
    private String finderName;          // 发现人姓名
    private String finderPhone;         // 发现人联系方式
    private String finderStudentId;     // 发现人学号（如果是学生）
    private Date findTime;              // 发现时间
    private String findLocation;        // 发现地点
    private String findDescription;     // 发现时动物状况描述
    
    // 救助信息
    private String rescuerName;         // 救助人姓名
    private String rescuerPhone;        // 救助人联系方式
    private Date rescueTime;            // 救助时间
    private String rescueProcess;       // 救助过程描述
    private String initialCondition;    // 初始健康状况
    private String emergencyTreatment;  // 紧急处理措施
    
    // 送达信息
    private Integer stationId;          // 送达救助站ID
    private Date deliveryTime;          // 送达救助站时间
    private String deliveryNote;        // 送达备注
    
    // 附件
    private String photoPath;           // 救助照片路径（多个用逗号分隔）
    
    private String rescueStatus;        // 救助状态：FOUND/RESCUING/DELIVERED/COMPLETED
    private Integer operatorId;         // 记录人ID
    private Date createTime;            // 创建时间
    private Date updateTime;            // 更新时间

    // 关联信息
    @TableField(exist = false)
    private Animal animal;              // 动物信息
    @TableField(exist = false)
    private RescueStation rescueStation; // 救助站信息
    @TableField(exist = false)
    private User operator;              // 记录人信息
}
