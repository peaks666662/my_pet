package com.example.animal.service;

import com.example.animal.entity.RescueStation;
import java.util.List;

public interface RescueStationService { // 修正接口名
    List<RescueStation> getAllStations();
    RescueStation getStationById(Integer id);
}