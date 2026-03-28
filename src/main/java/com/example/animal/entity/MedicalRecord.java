package com.example.animal.entity;

import com.baomidou.mybatisplus.annotation.TableField;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.Data;
import org.springframework.format.annotation.DateTimeFormat;

import java.util.Date;

/**
 * 医疗记录实体类
 * 用于管理动物的医疗档案（疫苗、看病、绝育、用药等）
 */
@Data
@TableName("medical_record")
public class MedicalRecord {
    private Integer id;                 // 医疗记录ID（主键）
    private Integer animalId;           // 动物ID
    // 新增：存储动物名称的字段
    private String animalName;
    
    private String recordType;          // 记录类型：VACCINE/TREATMENT/STERILIZATION/MEDICATION/CHECKUP
                                        // 疫苗接种/看病治疗/绝育手术/用药记录/常规检查
                                        // 记录日期：添加格式化注解（匹配前端yyyy-MM-dd格式）


    
    private String recordTitle;         // 记录标题（如：狂犬疫苗第一针）
    @DateTimeFormat(pattern = "yyyy-MM-dd")
    private Date recordDate;            // 记录日期
    private String hospital;            // 医院/诊所名称
    private String doctor;              // 医生姓名
    
    // 详细信息
    private String diagnosis;           // 诊断结果
    private String treatment;           // 治疗方案
    private String medication;          // 用药情况
    private String expense;             // 费用（字符串，方便记录"约200元"这类）
    
    // 附件
    private String prescriptionPath;    // 处方单照片路径
    private String reportPath;          // 诊断报告路径
    private String attachmentPath;      // 其他附件路径（多个用逗号分隔）
    
    private String remark;              // 备注
    private String nextFollowUp;        // 下次复查/接种时间说明
    @DateTimeFormat(pattern = "yyyy-MM-dd")
    private Date nextFollowUpDate;      // 下次复查日期
    // 与数据库字段映射（解决set方法找不到的问题）
    @TableField("prescription_photo")
    private String prescriptionPhoto;
    @TableField("diagnosis_report")
    private String diagnosisReport;
    
    private Integer operatorId;         // 记录人ID
    private Date createTime;            // 创建时间
    private Date updateTime;            // 更新时间

    // 关联信息
    @TableField(exist = false)
    private Animal animal;              // 动物信息
    @TableField(exist = false)
    private User operator;              // 记录人信息
}
