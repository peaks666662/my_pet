package com.example.animal.mapper;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.example.animal.entity.AdoptFollowUp;
import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Param;
import java.util.List;

/**
 * 领养回访Mapper接口
 */
@Mapper
public interface AdoptFollowUpMapper extends BaseMapper<AdoptFollowUp> {
    
    // 根据领养申请ID查询回访记录
    List<AdoptFollowUp> selectByApplyId(@Param("adoptApplyId") Integer adoptApplyId);
    
    // 查询待回访列表（按计划日期排序）
    List<AdoptFollowUp> selectPendingFollowUps();
    
    // 查询逾期未回访列表
    List<AdoptFollowUp> selectOverdueFollowUps();
    
    // 根据动物ID查询所有回访记录
    List<AdoptFollowUp> selectByAnimalId(@Param("animalId") Integer animalId);
}
