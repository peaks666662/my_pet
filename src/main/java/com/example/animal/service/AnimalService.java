// com/example/animal/service/AnimalService.java
package com.example.animal.service;

import com.baomidou.mybatisplus.extension.service.IService;
import com.example.animal.entity.Animal;

import java.util.List;

public interface AnimalService extends IService<Animal> { // 继承IService获取通用CRUD
    // 1. 获取所有动物列表
    List<Animal> getAllAnimals();

    // 2. 根据ID获取动物详情
    Animal getAnimalById(Integer id);

    // 3. 按条件筛选动物
    List<Animal> listByFilter(String keyword, String type, String status);

    Animal getById(Integer id);// 根据ID查询动物

    void deleteById(Integer id); // 根据ID删除动物

    // 4. 统计总动物数
    int countTotal();

    // 5. 按领养状态统计
    int countByAdoptStatus(String status);

    // 6. 更新动物信息（IService已有updateById，此处保留自定义）
    void update(Animal animal);

    boolean save(Animal animal);

    void updateAnimal(Animal animal);
}