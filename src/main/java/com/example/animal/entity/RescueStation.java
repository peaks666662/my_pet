package com.example.animal.entity;

import lombok.Data;
import java.util.Date;

/**
 * 救助站实体类（对应数据库rescue_station表）
 */
@Data
public class RescueStation {
    private Integer id; // 救助站ID（主键）
    private String stationName; // 救助站名称（对应station_name）
    private String contactPerson; // 联系人（对应contact_person）
    private String phone; // 联系电话（对应phone）
    private String address; // 地址（对应address）
    private Date createTime; // 创建时间（对应create_time）
    private Date updateTime; // 更新时间（对应update_time）
}