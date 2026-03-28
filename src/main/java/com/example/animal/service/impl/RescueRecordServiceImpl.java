package com.example.animal.service.impl;

import com.example.animal.entity.RescueRecord;
import com.example.animal.mapper.RescueRecordMapper;
import com.example.animal.service.RescueRecordService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.Date;
import java.util.List;

/**
 * 救助记录Service实现类
 */
@Service
public class RescueRecordServiceImpl implements RescueRecordService {

    @Autowired
    private RescueRecordMapper rescueRecordMapper;

    @Override
    public boolean addRecord(RescueRecord record) {
        record.setCreateTime(new Date());
        record.setUpdateTime(new Date());
        if (record.getRescueStatus() == null) {
            record.setRescueStatus("FOUND");
        }
        return rescueRecordMapper.insert(record) > 0;
    }

    @Override
    public boolean updateRecord(RescueRecord record) {
        record.setUpdateTime(new Date());
        return rescueRecordMapper.updateById(record) > 0;
    }

    @Override
    public boolean deleteRecord(Integer id) {
        return rescueRecordMapper.deleteById(id) > 0;
    }

    @Override
    public RescueRecord getById(Integer id) {
        return rescueRecordMapper.selectById(id);
    }

    @Override
    public RescueRecord getByAnimalId(Integer animalId) {
        return rescueRecordMapper.selectByAnimalId(animalId);
    }

    @Override
    public List<RescueRecord> getByStatus(String rescueStatus) {
        return rescueRecordMapper.selectByStatus(rescueStatus);
    }

    @Override
    public List<RescueRecord> getByStationId(Integer stationId) {
        return rescueRecordMapper.selectByStationId(stationId);
    }

    @Override
    public RescueRecord getDetail(Integer id) {
        return rescueRecordMapper.selectDetailById(id);
    }

    @Override
    public boolean updateStatus(Integer id, String status) {
        RescueRecord record = rescueRecordMapper.selectById(id);
        if (record == null) {
            return false;
        }
        record.setRescueStatus(status);
        record.setUpdateTime(new Date());
        return rescueRecordMapper.updateById(record) > 0;
    }
}
