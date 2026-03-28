package com.example.animal.entity;

import com.baomidou.mybatisplus.annotation.TableField;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.Data;
import org.springframework.web.multipart.MultipartFile;

import java.util.Date;

@Data
@TableName("animal") // 匹配数据库表名
public class Animal {
    private Integer id;             // 动物ID
    private String animalName;      // 动物昵称
    private String animalType;      // 类型：cat/dog/other
    private String breed;           // 品种
    private String age;             // 年龄
    private String gender;          // 性别：male/female/unknown
    private String sterilizationStatus; // 是否绝育
    private String vaccineStatus;   // 疫苗情况
    private String healthStatus;    // 健康状况
    private Integer stationId;      // 所属救助站ID
    private String photoPath;       // 照片路径
    private String adoptStatus;     // 领养状态：available/adopted/fostering（核心字段，对应数据库adopt_status）
    private String description;     // 描述
    private Date createTime;        // 创建时间
    private Date updateTime;        // 更新时间
    @TableField(exist = false)
    private MultipartFile animalPhoto; // 接收前端上传的照片文件（非数据库字段）
    // 新增：补充 remark 属性（匹配 SQL 中的 remark 字段）
    private String remark;          // 备注
    private String adoptionStatus; // 新增/确认该属性（对应数据库adoption_status）
    // 关联救助站信息（多表查询用）
    @TableField(exist = false)
    private RescueStation rescueStation;
}