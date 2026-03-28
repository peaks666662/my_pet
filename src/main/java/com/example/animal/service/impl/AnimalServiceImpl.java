// com/example/animal/service/impl/AnimalServiceImpl.java
package com.example.animal.service.impl;

import com.baomidou.mybatisplus.core.conditions.query.QueryWrapper;
import com.baomidou.mybatisplus.core.toolkit.StringUtils;
import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.example.animal.entity.Animal;
import com.example.animal.mapper.AnimalMapper;
import com.example.animal.service.AnimalService;
import org.springframework.cache.annotation.Cacheable;
import org.springframework.stereotype.Service;

import javax.annotation.Resource;
import java.util.List;

@Service
public class AnimalServiceImpl extends ServiceImpl<AnimalMapper, Animal> implements AnimalService {

    @Resource
    private AnimalMapper animalMapper;

    // 1. 获取所有动物列表
    @Override
    @Cacheable(key = "animal_list", cacheNames = "animalCache")
    public List<Animal> getAllAnimals() {
        return animalMapper.selectAll();
    }

    // 2. 根据ID获取动物详情
    @Override
    public Animal getAnimalById(Integer id) {
        return this.getById(id);
    }

    // 3. 按条件筛选动物（参数名与Controller一致：keyword/type/status）
    @Override
    public List<Animal> listByFilter(String keyword, String type, String status) {
        return animalMapper.listByFilter(keyword, type, status);
    }

    @Override
    public Animal getById(Integer id) {
        return animalMapper.selectById(id); // 调用Mapper查询数据
    }

    @Override
    public void deleteById(Integer id) {

    }


    // 4. 统计总动物数
    @Override
    public int countTotal() {
        return Math.toIntExact(this.count());
    }

    // 5. 按领养状态统计
    @Override
    public int countByAdoptStatus(String status) {
        QueryWrapper<Animal> wrapper = new QueryWrapper<>();
        wrapper.eq("adopt_status", status);
        return Math.toIntExact(this.count(wrapper));
    }

    // 6. 更新动物信息
    @Override
    public void update(Animal animal) {
        this.updateById(animal);
    }
    @Override
    public boolean save(Animal animal) {
        // 调用Mapper插入数据，返回受影响行数>0则成功
        return animalMapper.insert(animal) > 0;
    }

    @Override
    public void updateAnimal(Animal animal) {
        animalMapper.updateById(animal); // 如果用MyBatis-Plus，直接用updateById；如果是自定义SQL，调用对应的update方法
    }
}