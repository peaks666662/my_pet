package com.example.animal.entity;

import com.baomidou.mybatisplus.annotation.TableField;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.Data;
import org.apache.ibatis.type.Alias;

import java.util.Date;
@Alias("User") // 显式指定别名（大小写和XML中一致）
@Data // Lombok注解，自动生成get/set/toString
@TableName("user")
public class User {
    private Integer id;             // 用户ID
    // 数据库里的user_role列（jjj的user_role是super_admin），加注解映射
    @TableField("user_role")
    private String userRole;        // 角色：student/admin/station_admin
    private String studentId;       // 学号
    private String username;        // 用户名
    private String password;        // 密码（加密存储）
    private String phone;           // 电话
    private String wechat;          // 微信

    private String role;      // 新增：角色字段（值：guest/volunteer/admin/super_admin）
    private Integer stationId;      // 关联救助站ID
    private Date createTime;        // 创建时间
    private Date updateTime;        // 更新时间
}