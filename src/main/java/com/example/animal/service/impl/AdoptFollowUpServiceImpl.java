package com.example.animal.service.impl;

import com.example.animal.entity.AdoptFollowUp;
import com.example.animal.mapper.AdoptFollowUpMapper;
import com.example.animal.service.AdoptFollowUpService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.Calendar;
import java.util.Date;
import java.util.List;

/**
 * 领养回访Service实现类
 */
@Service
public class AdoptFollowUpServiceImpl implements AdoptFollowUpService {

    @Autowired
    private AdoptFollowUpMapper followUpMapper;

    @Override
    public boolean createFollowUp(AdoptFollowUp followUp) {
        followUp.setCreateTime(new Date());
        followUp.setUpdateTime(new Date());
        if (followUp.getFollowUpStatus() == null) {
            followUp.setFollowUpStatus("PENDING");
        }
        return followUpMapper.insert(followUp) > 0;
    }

    @Override
    public boolean createFollowUpPlan(Integer adoptApplyId, Integer animalId, Integer userId) {
        Date now = new Date();
        Calendar calendar = Calendar.getInstance();
        calendar.setTime(now);
        
        // 创建1周回访计划
        AdoptFollowUp oneWeek = new AdoptFollowUp();
        oneWeek.setAdoptApplyId(adoptApplyId);
        oneWeek.setAnimalId(animalId);
        oneWeek.setUserId(userId);
        oneWeek.setFollowUpType("ONE_WEEK");
        calendar.add(Calendar.WEEK_OF_YEAR, 1);
        oneWeek.setScheduledDate(calendar.getTime());
        oneWeek.setFollowUpStatus("PENDING");
        oneWeek.setCreateTime(now);
        oneWeek.setUpdateTime(now);
        followUpMapper.insert(oneWeek);
        
        // 创建1月回访计划
        AdoptFollowUp oneMonth = new AdoptFollowUp();
        oneMonth.setAdoptApplyId(adoptApplyId);
        oneMonth.setAnimalId(animalId);
        oneMonth.setUserId(userId);
        oneMonth.setFollowUpType("ONE_MONTH");
        calendar.setTime(now);
        calendar.add(Calendar.MONTH, 1);
        oneMonth.setScheduledDate(calendar.getTime());
        oneMonth.setFollowUpStatus("PENDING");
        oneMonth.setCreateTime(now);
        oneMonth.setUpdateTime(now);
        followUpMapper.insert(oneMonth);
        
        // 创建3月回访计划
        AdoptFollowUp threeMonth = new AdoptFollowUp();
        threeMonth.setAdoptApplyId(adoptApplyId);
        threeMonth.setAnimalId(animalId);
        threeMonth.setUserId(userId);
        threeMonth.setFollowUpType("THREE_MONTH");
        calendar.setTime(now);
        calendar.add(Calendar.MONTH, 3);
        threeMonth.setScheduledDate(calendar.getTime());
        threeMonth.setFollowUpStatus("PENDING");
        threeMonth.setCreateTime(now);
        threeMonth.setUpdateTime(now);
        followUpMapper.insert(threeMonth);
        
        return true;
    }

    @Override
    public boolean updateFollowUp(AdoptFollowUp followUp) {
        followUp.setUpdateTime(new Date());
        if (followUp.getActualDate() == null && "COMPLETED".equals(followUp.getFollowUpStatus())) {
            followUp.setActualDate(new Date());
        }
        return followUpMapper.updateById(followUp) > 0;
    }

    @Override
    public AdoptFollowUp getById(Integer id) {
        return followUpMapper.selectById(id);
    }

    @Override
    public List<AdoptFollowUp> getByApplyId(Integer adoptApplyId) {
        return followUpMapper.selectByApplyId(adoptApplyId);
    }

    @Override
    public List<AdoptFollowUp> getPendingFollowUps() {
        return followUpMapper.selectPendingFollowUps();
    }

    @Override
    public List<AdoptFollowUp> getOverdueFollowUps() {
        return followUpMapper.selectOverdueFollowUps();
    }

    @Override
    public List<AdoptFollowUp> getByAnimalId(Integer animalId) {
        return followUpMapper.selectByAnimalId(animalId);
    }
}
