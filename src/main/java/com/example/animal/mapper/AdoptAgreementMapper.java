package com.example.animal.mapper;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.example.animal.entity.AdoptAgreement;
import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Param;

/**
 * 领养协议Mapper接口
 */
@Mapper
public interface AdoptAgreementMapper extends BaseMapper<AdoptAgreement> {
    
    // 根据领养申请ID查询协议
    AdoptAgreement selectByApplyId(@Param("adoptApplyId") Integer adoptApplyId);
    
    // 根据协议编号查询
    AdoptAgreement selectByAgreementNo(@Param("agreementNo") String agreementNo);
    
    // 生成协议编号
    String generateAgreementNo();
}
