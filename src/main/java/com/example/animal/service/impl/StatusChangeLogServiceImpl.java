package com.example.animal.service.impl;

import com.example.animal.common.UserRole;
import com.example.animal.entity.StatusChangeLog;
import com.example.animal.entity.User;
import com.example.animal.mapper.StatusChangeLogMapper;
import com.example.animal.service.StatusChangeLogService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.Date;
import java.util.List;

/**
 * 状态变更日志Service实现类
 */
@Service
public class StatusChangeLogServiceImpl implements StatusChangeLogService {

    @Autowired
    private StatusChangeLogMapper statusChangeLogMapper;

    @Override
    public boolean logChange(Integer animalId, String changeType, String fieldName,
                             String oldValue, String newValue, String changeReason,
                             User operator, String operatorIp) {
        StatusChangeLog log = new StatusChangeLog();
        log.setAnimalId(animalId);
        log.setChangeType(changeType);
        log.setFieldName(fieldName);
        log.setOldValue(oldValue);
        log.setNewValue(newValue);
        log.setChangeReason(changeReason);
        
        if (operator != null) {
            log.setOperatorId(operator.getId());
            log.setOperatorName(operator.getUsername());
            log.setOperatorRole(operator.getUserRole());
        }
        log.setOperatorIp(operatorIp);
        log.setChangeTime(new Date());
        
        return statusChangeLogMapper.insert(log) > 0;
    }

    @Override
    public List<StatusChangeLog> getByAnimalId(Integer animalId) {
        return statusChangeLogMapper.selectByAnimalId(animalId);
    }

    @Override
    public List<StatusChangeLog> getByChangeType(Integer animalId, String changeType) {
        return statusChangeLogMapper.selectByChangeType(animalId, changeType);
    }

    @Override
    public List<StatusChangeLog> getByOperatorId(Integer operatorId) {
        return statusChangeLogMapper.selectByOperatorId(operatorId);
    }

    @Override
    public List<StatusChangeLog> getAllWithPage(int page, int size) {
        int offset = (page - 1) * size;
        return statusChangeLogMapper.selectAllWithPage(offset, size);
    }

    @Override
    public long count() {
        return statusChangeLogMapper.selectCount(null);
    }
}
