package com.example.animal.service;

import com.example.animal.entity.RescueRecord;
import java.util.List;

/**
 * 救助记录Service接口
 */
public interface RescueRecordService {
    
    // 添加救助记录
    boolean addRecord(RescueRecord record);
    
    // 更新救助记录
    boolean updateRecord(RescueRecord record);
    
    // 删除救助记录
    boolean deleteRecord(Integer id);
    
    // 根据ID查询
    RescueRecord getById(Integer id);
    
    // 根据动物ID查询救助记录
    RescueRecord getByAnimalId(Integer animalId);
    
    // 根据救助状态查询
    List<RescueRecord> getByStatus(String rescueStatus);
    
    // 根据救助站ID查询
    List<RescueRecord> getByStationId(Integer stationId);
    
    // 获取详情（带关联信息）
    RescueRecord getDetail(Integer id);
    
    // 更新救助状态
    boolean updateStatus(Integer id, String status);
}
