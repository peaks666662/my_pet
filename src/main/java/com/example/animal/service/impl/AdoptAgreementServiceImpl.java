package com.example.animal.service.impl;

import com.example.animal.entity.AdoptAgreement;
import com.example.animal.entity.AdoptApply;
import com.example.animal.entity.Animal;
import com.example.animal.mapper.AdoptAgreementMapper;
import com.example.animal.mapper.AdoptApplyMapper;
import com.example.animal.mapper.AnimalMapper;
import com.example.animal.service.AdoptAgreementService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.text.SimpleDateFormat;
import java.util.Date;

/**
 * 领养协议Service实现类
 */
@Service
public class AdoptAgreementServiceImpl implements AdoptAgreementService {

    @Autowired
    private AdoptAgreementMapper agreementMapper;

    @Autowired
    private AdoptApplyMapper adoptApplyMapper;

    @Autowired
    private AnimalMapper animalMapper;

    @Override
    public boolean createDraft(AdoptAgreement agreement) {
        agreement.setAgreementStatus("DRAFT");
        agreement.setCreateTime(new Date());
        agreement.setUpdateTime(new Date());
        // 生成协议编号
        agreement.setAgreementNo(generateAgreementNo());
        return agreementMapper.insert(agreement) > 0;
    }

    @Override
    public AdoptAgreement generateAgreement(Integer adoptApplyId) {
        // 查询领养申请信息
        AdoptApply apply = adoptApplyMapper.selectById(adoptApplyId);
        if (apply == null) {
            return null;
        }
        
        // 查询动物信息
        Animal animal = animalMapper.selectById(apply.getAnimalId());
        
        // 创建协议
        AdoptAgreement agreement = new AdoptAgreement();
        agreement.setAdoptApplyId(adoptApplyId);
        agreement.setAnimalId(apply.getAnimalId());
        agreement.setAdopterId(apply.getUserId());
        agreement.setAgreementNo(generateAgreementNo());
        
        // 填充领养人信息
        agreement.setAdopterName(apply.getApplicantName());
        agreement.setAdopterPhone(apply.getContactPhone());
        agreement.setAdopterAddress(apply.getAddress());
        
        // 填充救助站信息（如果动物有关联救助站）
        if (animal != null && animal.getStationId() != null) {
            agreement.setStationId(animal.getStationId());
        }
        
        // 生成协议内容模板
        agreement.setAgreementContent(generateAgreementContent(apply, animal));
        agreement.setAgreementStatus("PENDING_SIGN");
        agreement.setCreateTime(new Date());
        agreement.setUpdateTime(new Date());
        
        agreementMapper.insert(agreement);
        return agreement;
    }

    @Override
    public boolean adopterSign(Integer agreementId, String signature) {
        AdoptAgreement agreement = agreementMapper.selectById(agreementId);
        if (agreement == null) {
            return false;
        }
        agreement.setAdopterSignature(signature);
        agreement.setAdopterSignTime(new Date());
        agreement.setUpdateTime(new Date());
        
        // 如果救助站已签署，则协议生效
        if (agreement.getStationSignature() != null) {
            agreement.setAgreementStatus("SIGNED");
        }
        return agreementMapper.updateById(agreement) > 0;
    }

    @Override
    public boolean stationSign(Integer agreementId, String signature) {
        AdoptAgreement agreement = agreementMapper.selectById(agreementId);
        if (agreement == null) {
            return false;
        }
        agreement.setStationSignature(signature);
        agreement.setStationSignTime(new Date());
        agreement.setUpdateTime(new Date());
        
        // 如果领养人已签署，则协议生效
        if (agreement.getAdopterSignature() != null) {
            agreement.setAgreementStatus("SIGNED");
        }
        return agreementMapper.updateById(agreement) > 0;
    }

    @Override
    public AdoptAgreement getById(Integer id) {
        return agreementMapper.selectById(id);
    }

    @Override
    public AdoptAgreement getByApplyId(Integer adoptApplyId) {
        return agreementMapper.selectByApplyId(adoptApplyId);
    }

    @Override
    public AdoptAgreement getByAgreementNo(String agreementNo) {
        return agreementMapper.selectByAgreementNo(agreementNo);
    }

    @Override
    public boolean updateStatus(Integer id, String status) {
        AdoptAgreement agreement = agreementMapper.selectById(id);
        if (agreement == null) {
            return false;
        }
        agreement.setAgreementStatus(status);
        agreement.setUpdateTime(new Date());
        return agreementMapper.updateById(agreement) > 0;
    }

    /**
     * 生成协议编号（格式：AGR + 年月 + 4位序号）
     */
    private String generateAgreementNo() {
        SimpleDateFormat sdf = new SimpleDateFormat("yyyyMM");
        String prefix = "AGR" + sdf.format(new Date());
        // 简单实现：使用时间戳后4位
        String suffix = String.format("%04d", System.currentTimeMillis() % 10000);
        return prefix + suffix;
    }

    /**
     * 生成协议内容模板
     */
    private String generateAgreementContent(AdoptApply apply, Animal animal) {
        StringBuilder content = new StringBuilder();
        content.append("【校园流浪动物领养协议】\n\n");
        content.append("甲方（救助站/管理方）：校园流浪动物救助站\n");
        content.append("乙方（领养人）：").append(apply.getApplicantName()).append("\n\n");
        content.append("一、领养动物信息\n");
        if (animal != null) {
            content.append("动物名称：").append(animal.getAnimalName()).append("\n");
            content.append("动物类型：").append(animal.getAnimalType()).append("\n");
            content.append("品种：").append(animal.getBreed()).append("\n");
        }
        content.append("\n二、领养人承诺\n");
        content.append(apply.getAdoptCommitment()).append("\n");
        content.append("\n三、协议条款\n");
        content.append("1. 乙方承诺善待领养动物，提供充足的食物、饮水和舒适的居住环境。\n");
        content.append("2. 乙方承诺定期带领养动物进行健康检查和必要的疫苗接种。\n");
        content.append("3. 乙方承诺配合甲方的回访工作。\n");
        content.append("4. 如因特殊原因无法继续饲养，乙方应及时联系甲方，不得随意遗弃。\n");
        return content.toString();
    }
}
