package com.example.animal.service;

import com.example.animal.entity.StatusChangeLog;
import com.example.animal.entity.User;
import java.util.List;

/**
 * 状态变更日志Service接口
 */
public interface StatusChangeLogService {
    
    /**
     * 记录状态变更（核心方法）
     * @param animalId 动物ID
     * @param changeType 变更类型
     * @param fieldName 变更字段名
     * @param oldValue 旧值
     * @param newValue 新值
     * @param changeReason 变更原因
     * @param operator 操作人
     * @param operatorIp 操作人IP
     */
    boolean logChange(Integer animalId, String changeType, String fieldName, 
                      String oldValue, String newValue, String changeReason, 
                      User operator, String operatorIp);
    
    // 根据动物ID查询所有变更日志
    List<StatusChangeLog> getByAnimalId(Integer animalId);
    
    // 根据变更类型查询
    List<StatusChangeLog> getByChangeType(Integer animalId, String changeType);
    
    // 根据操作人查询
    List<StatusChangeLog> getByOperatorId(Integer operatorId);
    
    // 分页查询所有日志
    List<StatusChangeLog> getAllWithPage(int page, int size);
    
    // 获取日志总数
    long count();
}
