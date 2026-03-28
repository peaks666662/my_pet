package com.example.animal.service;

import com.example.animal.entity.AdoptFollowUp;
import java.util.List;

/**
 * 领养回访Service接口
 */
public interface AdoptFollowUpService {
    
    // 创建回访记录
    boolean createFollowUp(AdoptFollowUp followUp);
    
    // 批量创建回访计划（领养成功后自动创建1周、1月、3月回访计划）
    boolean createFollowUpPlan(Integer adoptApplyId, Integer animalId, Integer userId);
    
    // 更新回访记录（记录回访结果）
    boolean updateFollowUp(AdoptFollowUp followUp);
    
    // 根据ID查询
    AdoptFollowUp getById(Integer id);
    
    // 根据领养申请ID查询回访记录
    List<AdoptFollowUp> getByApplyId(Integer adoptApplyId);
    
    // 查询待回访列表
    List<AdoptFollowUp> getPendingFollowUps();
    
    // 查询逾期未回访列表
    List<AdoptFollowUp> getOverdueFollowUps();
    
    // 根据动物ID查询回访历史
    List<AdoptFollowUp> getByAnimalId(Integer animalId);
}
