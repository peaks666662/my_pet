package com.example.animal.service.impl;

import com.example.animal.entity.RescueStation;
import com.example.animal.mapper.RescueStationMapper;
import com.example.animal.service.RescueStationService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import java.util.List;

@Service // 添加Service注解
public class RescueStationServiceImpl implements RescueStationService { // 修正实现类名
    @Autowired
    private RescueStationMapper stationMapper;

    @Override
    public List<RescueStation> getAllStations() {
        return stationMapper.selectAll();
    }

    @Override
    public RescueStation getStationById(Integer id) {
        return stationMapper.selectById(id);
    }
}