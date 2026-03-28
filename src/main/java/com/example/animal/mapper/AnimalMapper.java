package com.example.animal.mapper;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.example.animal.entity.Animal;
import org.apache.ibatis.annotations.Insert;
import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Param;

import java.util.List;

@Mapper
public interface AnimalMapper extends BaseMapper<Animal> {
    // ===== 保留你的所有自定义方法（核心业务逻辑） =====
    // 供getAllAnimals()调用
    List<Animal> selectAll();

    // 供getAnimalById()调用（自定义Integer参数版，与BaseMapper的Serializable版不冲突）
    Animal selectById(Integer id);

    // 修正：参数名与Service层调用一致（keyword而非name）
    List<Animal> listByFilter(
            @Param("keyword") String keyword,
            @Param("type") String type,
            @Param("status") String status
    );

    // 供listByFilter()调用
    List<Animal> selectByFilter(String keyword, String type, String status);

    // 供countTotal()调用
    int countTotal();

    // 供countByAdoptStatus()调用
    int countByAdoptStatus(String status);

    // 插入动物数据（字段名和数据库表一致）
    @Insert("INSERT INTO animal (animal_name, animal_type, age, sterilization_status, health_status, adoption_status, photo_path, remark) " +
            "VALUES (#{animalName}, #{animalType}, #{age}, #{sterilizationStatus}, #{healthStatus}, #{adoptionStatus}, #{photoPath}, #{remark})")
    int insert(Animal animal);

    // ===== 删除所有BaseMapper的重写方法（这些方法BaseMapper已实现，重写会导致ew属性冲突） =====
    // 移除：deleteById/deleteByMap/delete/deleteBatchIds/update/selectBatchIds/selectByMap等所有@Override方法
}