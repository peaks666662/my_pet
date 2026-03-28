package com.example.animal.mapper;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.example.animal.entity.AdoptApply;
import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Param;
import org.apache.ibatis.annotations.Select;

import java.util.List;

/**
 * 领养申请Mapper接口
 * 扩展版：支持完整的领养流程管理
 */
@Mapper
public interface AdoptApplyMapper extends BaseMapper<AdoptApply> {
    // ===== 保留自定义方法，修复冲突和参数类型 =====
    // 移除：自定义insert方法（BaseMapper已实现，重写会冲突）


    // 修正：userId参数类型从Long改为Integer（匹配User实体的id类型）
    List<AdoptApply> selectByUserId(@Param("userId") Integer userId);

    // 更新申请状态（审核）
    int updateApplyStatus(AdoptApply apply);

    @Select("SELECT a.*, an.animal_name, u.username " +
            "FROM adopt_apply a " +
            "LEFT JOIN animal an ON a.animal_id = an.id " +
            "LEFT JOIN user u ON a.user_id = u.id " +
            "ORDER BY a.apply_time DESC")
    List<AdoptApply> selectAllWithDetail();

    // 查询申请详情（带关联信息）
    AdoptApply selectDetailById(@Param("id") Integer id);

    // 根据动物ID查询申请
    List<AdoptApply> selectByAnimalId(@Param("animalId") Integer animalId);

    // 根据状态查询申请
    List<AdoptApply> selectByStatus(@Param("status") String status);
}