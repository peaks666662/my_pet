package com.example.animal.mapper;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.example.animal.entity.StatusChangeLog;
import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Param;
import java.util.List;

/**
 * 状态变更日志Mapper接口
 */
@Mapper
public interface StatusChangeLogMapper extends BaseMapper<StatusChangeLog> {
    
    // 根据动物ID查询所有变更日志
    List<StatusChangeLog> selectByAnimalId(@Param("animalId") Integer animalId);
    
    // 根据变更类型查询
    List<StatusChangeLog> selectByChangeType(@Param("animalId") Integer animalId, @Param("changeType") String changeType);
    
    // 根据操作人查询
    List<StatusChangeLog> selectByOperatorId(@Param("operatorId") Integer operatorId);
    
    // 分页查询所有日志
    List<StatusChangeLog> selectAllWithPage(@Param("offset") int offset, @Param("limit") int limit);
}
