package com.example.animal.entity;

import com.baomidou.mybatisplus.annotation.TableField;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.Data;
import java.util.Date;

/**
 * 领养协议实体类
 * 用于生成和管理电子版领养协议
 */
@Data
@TableName("adopt_agreement")
public class AdoptAgreement {
    private Integer id;                 // 协议ID（主键）
    private Integer adoptApplyId;       // 关联领养申请ID
    private Integer animalId;           // 动物ID
    private Integer adopterId;          // 领养人ID
    
    private String agreementNo;         // 协议编号（自动生成，如：AGR2025120001）
    private String agreementContent;    // 协议内容（JSON或富文本格式）
    
    // 领养方信息
    private String adopterName;         // 领养人姓名
    private String adopterIdCard;       // 领养人身份证号
    private String adopterPhone;        // 领养人电话
    private String adopterAddress;      // 领养人地址
    
    // 救助站/管理方信息
    private Integer stationId;          // 救助站ID
    private String stationName;         // 救助站名称
    private String stationContact;      // 救助站联系人
    
    // 签署信息
    private String adopterSignature;    // 领养人签名（图片路径或Base64）
    private Date adopterSignTime;       // 领养人签署时间
    private String stationSignature;    // 救助站签章（图片路径）
    private Date stationSignTime;       // 救助站签署时间
    
    private String agreementStatus;     // 协议状态：DRAFT/PENDING_SIGN/SIGNED/CANCELLED
    private String attachmentPath;      // 附件路径（上传的证明材料）
    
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
    private RescueStation rescueStation; // 救助站信息
}
