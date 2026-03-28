package com.example.animal.service.impl;

import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.example.animal.entity.MedicalRecord;
import com.example.animal.mapper.MedicalRecordMapper;
import com.example.animal.service.MedicalRecordService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.Date;
import java.util.List;
import java.util.stream.Collectors;

/**
 * 医疗记录Service实现类
 */
@Service
public class MedicalRecordServiceImpl  extends ServiceImpl<MedicalRecordMapper, MedicalRecord>
        implements MedicalRecordService  {

    @Autowired
    private MedicalRecordMapper medicalRecordMapper;

    @Override
    public boolean addRecord(MedicalRecord record) {
        record.setCreateTime(new Date());
        record.setUpdateTime(new Date());
        return medicalRecordMapper.insert(record) > 0;
    }

    @Override
    public boolean updateRecord(MedicalRecord record) {
        record.setUpdateTime(new Date());
        return medicalRecordMapper.updateById(record) > 0;
    }
    // 实现接口方法
    @Override
    public List<MedicalRecord> getAllWithAnimalName() {
        return medicalRecordMapper.selectAllWithAnimalName();
    }


    @Override
    public boolean deleteRecord(Integer id) {
        return medicalRecordMapper.deleteById(id) > 0;
    }

    @Override
    public MedicalRecord getById(Integer id) {
        return medicalRecordMapper.selectById(id);
    }

    @Override
    public List<MedicalRecord> getByAnimalId(Integer animalId) {
        return medicalRecordMapper.selectByAnimalId(animalId);
    }

    @Override
    public List<MedicalRecord> getByType(Integer animalId, String recordType) {
        return medicalRecordMapper.selectByType(animalId, recordType);
    }

    @Override
    public List<MedicalRecord> getNeedFollowUp() {
        return medicalRecordMapper.selectNeedFollowUp();
    }

    @Override
    public List<MedicalRecord> getVaccineRecords(Integer animalId) {
        return getByType(animalId, "VACCINE");
    }

    @Override
    public MedicalRecord getSterilizationRecord(Integer animalId) {
        List<MedicalRecord> records = getByType(animalId, "STERILIZATION");
        return records.isEmpty() ? null : records.get(0);
    }
}
