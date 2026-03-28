package com.example.animal.entity;

import com.baomidou.mybatisplus.annotation.TableField;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.Data;
import java.util.Date;

/**
 * 领养申请实体类（对应数据库adopt_apply表）
 * 扩展版：支持完整的领养流程管理
 */
@Data
@TableName("adopt_apply")
public class AdoptApply {
    private Integer id;                 // 申请ID（主键）
    private Integer userId;             // 申请人ID（对应user_id，关联user表）
    private Integer animalId;           // 申请领养的动物ID（对应animal_id，关联animal表）
    
    // === 新增字段：申请人详细信息 ===
    private String applicantName;       // 申请人姓名
    private String studentId;           // 学号
    private String contactPhone;        // 联系电话
    private String contactWechat;       // 微信号
    private String address;             // 居住地址
    private String adoptCommitment;     // 领养承诺（承诺内容）
    // 新增：动物名称字段（映射数据库的animal_name）
    @TableField("animal_name")
    private String animalName;
    
    private String applyReason;         // 领养理由（对应apply_reason）
    private String applyStatus;         // 申请状态（pending/approved/rejected/canceled）
    private String reviewOpinion;       // 审核意见（对应review_opinion）
    private Integer reviewerId;         // 审核人ID
    private Date applyTime;             // 申请时间（对应apply_time）
    private Date reviewTime;            // 审核时间（对应review_time）

    // === 扩展字段：关联查询用 ===
    @TableField(exist = false)
    private User user;                  // 申请人信息
    @TableField(exist = false)
    private Animal animal;              // 申请领养的动物信息
    @TableField(exist = false)
    private User reviewer;              // 审核人信息
}