package com.example.animal.service;

import com.example.animal.entity.AdoptAgreement;

/**
 * 领养协议Service接口
 */
public interface AdoptAgreementService {
    
    // 创建协议草稿
    boolean createDraft(AdoptAgreement agreement);
    
    // 生成协议（根据领养申请自动填充信息）
    AdoptAgreement generateAgreement(Integer adoptApplyId);
    
    // 领养人签署
    boolean adopterSign(Integer agreementId, String signature);
    
    // 救助站签署
    boolean stationSign(Integer agreementId, String signature);
    
    // 根据ID查询
    AdoptAgreement getById(Integer id);
    
    // 根据领养申请ID查询
    AdoptAgreement getByApplyId(Integer adoptApplyId);
    
    // 根据协议编号查询
    AdoptAgreement getByAgreementNo(String agreementNo);
    
    // 更新协议状态
    boolean updateStatus(Integer id, String status);
}
