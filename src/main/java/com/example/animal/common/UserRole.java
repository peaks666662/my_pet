package com.example.animal.common;

import lombok.Getter;

/**
 * 关键修改：枚举code值和数据库user_role字段完全一致（比如数据库是super_admin，code就写super_admin）
 */
@Getter
public enum UserRole {
    // 枚举值：code（匹配数据库），name（显示名）
    SUPER_ADMIN("super_admin", "超级管理员"),  // 对应数据库的super_admin
    ADMIN("admin", "管理员"),                  // 对应数据库的admin
    VOLUNTEER("volunteer", "志愿者"),          // 对应数据库的volunteer
    STUDENT("student", "学生"),                // 对应数据库的student
    GUEST("guest", "普通用户");                    // 对应数据库的guest

    private final String code;   // 必须和数据库user_role字段值完全一致
    private final String name;   // 角色名称，仅用于显示

    UserRole(String code, String name) {
        this.code = code;
        this.name = name;
    }

    /**
     * 修复：根据数据库code解析枚举（容错+忽略大小写）
     */
    public static UserRole fromCode(String code) {
        // 空值直接返回游客
        if (code == null || code.trim().isEmpty()) {
            return GUEST;
        }
        // 遍历枚举，忽略大小写匹配（兼容数据库大小写问题）
        for (UserRole role : values()) {
            if (role.getCode().equalsIgnoreCase(code.trim())) {
                return role;
            }
        }
        // 未匹配到抛异常（拦截器中已捕获）
        throw new IllegalArgumentException("无效的角色code：" + code);
    }

    /**
     * 修复：权限等级判断（超级管理员 > 管理员 > 志愿者 > 学生 > 游客）
     */
    public boolean hasPermission(UserRole requiredRole) {
        // 超级管理员默认有权限（拦截器已单独处理，这里兜底）
        if (this == SUPER_ADMIN) {
            return true;
        }
        // 权限等级：数值越小，权限越高
        int currentLevel = getLevel(this);
        int requiredLevel = getLevel(requiredRole);
        // 当前等级 ≤ 所需等级 → 有权限（比如管理员等级1 ≤ 管理员等级1 → 有权限）
        return currentLevel <= requiredLevel;
    }

    /**
     * 定义角色权限等级（核心：SUPER_ADMIN等级最低，权限最高）
     */
    private int getLevel(UserRole role) {
        switch (role) {
            case SUPER_ADMIN: return 0;
            case ADMIN: return 1;
            case VOLUNTEER: return 2;
            case STUDENT: return 3;
            case GUEST: return 4;
            default: return 5; // 未知角色，等级最低
        }
    }

}