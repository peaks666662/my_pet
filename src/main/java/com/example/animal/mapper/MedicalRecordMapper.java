package com.example.animal.mapper;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.example.animal.entity.MedicalRecord;
import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Param;
import org.apache.ibatis.annotations.Select;

import java.util.List;

/**
 * 医疗记录Mapper接口
 */
@Mapper
public interface MedicalRecordMapper extends BaseMapper<MedicalRecord> {

    // 关联查询所有医疗记录 + 对应动物名称
    @Select("SELECT mr.*, a.animal_name " +
            "FROM medical_record mr " +
            "LEFT JOIN animal a ON mr.animal_id = a.id " +
            "ORDER BY mr.record_date DESC")
    List<MedicalRecord> selectAllWithAnimalName();
    
    // 根据动物ID查询所有医疗记录
    List<MedicalRecord> selectByAnimalId(@Param("animalId") Integer animalId);
    
    // 根据记录类型查询
    List<MedicalRecord> selectByType(@Param("animalId") Integer animalId, @Param("recordType") String recordType);
    
    // 查询需要复查的记录（下次复查日期在指定范围内）
    List<MedicalRecord> selectNeedFollowUp();
}
