package com.example.animal.entity;

import lombok.Data;
import java.util.Date;

/**
 * 寄养预约实体类（对应数据库foster_book表）
 */
@Data
public class FosterBook {
    private Integer id; // 预约ID（主键）
    private Integer userId; // 寄养人ID（对应user_id，关联user表）
    private Integer animalId; // 寄养动物ID（对应animal_id，关联animal表）
    private Date startTime; // 寄养开始时间（对应start_time）
    private Date endTime; // 寄养结束时间（对应end_time）
    private String bookStatus; // 预约状态（对应book_status：pending/approved/rejected/completed/canceled）
    private String reviewOpinion; // 审核意见（对应review_opinion）
    private Date bookTime; // 预约时间（对应book_time）
    private Date reviewTime; // 审核时间（对应review_time）

    // 扩展：关联用户和动物信息（多表查询时使用）
    private User user; // 寄养人信息
    private Animal animal; // 寄养动物信息
}