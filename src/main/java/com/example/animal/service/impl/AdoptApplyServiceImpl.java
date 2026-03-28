package com.example.animal.service.impl;

import com.baomidou.mybatisplus.core.conditions.query.QueryWrapper;
import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.example.animal.entity.AdoptApply;
import com.example.animal.mapper.AdoptApplyMapper;
import com.example.animal.service.AdoptApplyService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import java.util.Date;
import java.util.List;

/**
 * 领养申请Service实现类
 * 扩展版：支持完整的领养流程管理
 */
@Service
public class AdoptApplyServiceImpl extends ServiceImpl<AdoptApplyMapper, AdoptApply> implements AdoptApplyService {
    @Autowired
    private AdoptApplyMapper applyMapper;

    @Override
    public List<AdoptApply> selectByUserId(Integer userId) {
        QueryWrapper<AdoptApply> wrapper = new QueryWrapper<>();
        wrapper.eq("user_id", userId); // 匹配数据库的user_id字段
        wrapper.orderByDesc("apply_time"); // 按申请时间倒序
        return this.list(wrapper);
    }

    @Override
    public boolean submitApply(AdoptApply apply) {
        apply.setApplyTime(new Date());
        apply.setApplyStatus("PENDING");
        return applyMapper.insert(apply) > 0;
    }

    @Override
    public List<AdoptApply> getMyApplies(Long userId) {
        return List.of();
    }

    @Override
    public List<AdoptApply> getByUserId(Integer userId) {
        QueryWrapper<AdoptApply> wrapper = new QueryWrapper<>();
        wrapper.eq("user_id", userId);
        wrapper.orderByDesc("apply_time");
        return applyMapper.selectList(wrapper);
    }

    @Override
    public int updateApplyStatus(AdoptApply apply) {
        return applyMapper.updateApplyStatus(apply);
    }

    @Override
    public List<AdoptApply> getAllApplies() {
        return applyMapper.selectAllWithDetail();
    }

    @Override
    public AdoptApply getApplyDetail(Integer id) {
        return applyMapper.selectDetailById(id);
    }
    
    @Override
    public AdoptApply getById(Integer id) {
        return applyMapper.selectById(id);
    }
    
    @Override
    public List<AdoptApply> getByAnimalId(Integer animalId) {
        return applyMapper.selectByAnimalId(animalId);
    }
    
    @Override
    public List<AdoptApply> getByStatus(String status) {
        return applyMapper.selectByStatus(status);
    }

}