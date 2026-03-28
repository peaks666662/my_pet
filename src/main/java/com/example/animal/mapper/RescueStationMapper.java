package com.example.animal.mapper;

import com.example.animal.entity.RescueStation;
import org.apache.ibatis.annotations.Mapper;
import java.util.List;

@Mapper
public interface RescueStationMapper {
    // 查询所有救助站
    List<RescueStation> selectAll();

    // 根据ID查询救助站
    RescueStation selectById(Integer id);
}