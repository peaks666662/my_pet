package com.example.animal.mapper;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.example.animal.entity.RescueRecord;
import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Param;
import java.util.List;

/**
 * 救助记录Mapper接口
 */
@Mapper
public interface RescueRecordMapper extends BaseMapper<RescueRecord> {
    
    // 根据动物ID查询救助记录
    RescueRecord selectByAnimalId(@Param("animalId") Integer animalId);
    
    // 根据救助状态查询
    List<RescueRecord> selectByStatus(@Param("rescueStatus") String rescueStatus);
    
    // 根据救助站ID查询
    List<RescueRecord> selectByStationId(@Param("stationId") Integer stationId);
    
    // 带关联信息的详情查询
    RescueRecord selectDetailById(@Param("id") Integer id);
}
