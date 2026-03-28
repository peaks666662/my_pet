package com.example.animal.service;

import com.baomidou.mybatisplus.extension.service.IService;
import com.example.animal.entity.MedicalRecord;
import java.util.List;

/**
 * 医疗记录Service接口
 */
public interface MedicalRecordService extends IService<MedicalRecord> {

    List<MedicalRecord> getAllWithAnimalName();
    // 添加医疗记录
    boolean addRecord(MedicalRecord record);
    
    // 更新医疗记录
    boolean updateRecord(MedicalRecord record);
    
    // 删除医疗记录
    boolean deleteRecord(Integer id);
    
    // 根据ID查询
    MedicalRecord getById(Integer id);
    
    // 根据动物ID查询所有医疗记录
    List<MedicalRecord> getByAnimalId(Integer animalId);
    
    // 根据记录类型查询
    List<MedicalRecord> getByType(Integer animalId, String recordType);
    
    // 查询需要复查的记录
    List<MedicalRecord> getNeedFollowUp();


    // 获取动物的疫苗接种记录
    List<MedicalRecord> getVaccineRecords(Integer animalId);
    
    // 获取动物的绝育记录
    MedicalRecord getSterilizationRecord(Integer animalId);
}
