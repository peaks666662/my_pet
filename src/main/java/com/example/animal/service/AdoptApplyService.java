package com.example.animal.service;

import com.baomidou.mybatisplus.extension.service.IService;
import com.example.animal.entity.AdoptApply;
import java.util.List;

/**
 * 领养申请Service接口
 * 扩展版：支持完整的领养流程管理
 */
public interface AdoptApplyService  extends IService<AdoptApply> {
    // 提交申请
    boolean submitApply(AdoptApply apply);
    
    // 按用户ID查申请
    List<AdoptApply> getMyApplies(Long userId);

    List<AdoptApply> selectByUserId(Integer userId);
    
    // 审核申请（更新状态）
    int updateApplyStatus(AdoptApply apply);
    
    // 获取所有申请列表（管理员用）
    List<AdoptApply> getAllApplies();
    
    // 获取申请详情（带关联信息）
    AdoptApply getApplyDetail(Integer id);


    AdoptApply getById(Integer id);

    // 根据动物ID查询申请
    List<AdoptApply> getByAnimalId(Integer animalId);
    
    // 根据状态查询申请
    List<AdoptApply> getByStatus(String status);

    List<AdoptApply> getByUserId(Integer userId);

}