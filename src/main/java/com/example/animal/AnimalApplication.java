package com.example.animal;

import org.mybatis.spring.annotation.MapperScan;
import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;
import org.springframework.cache.annotation.EnableCaching;

@SpringBootApplication
@EnableCaching
@MapperScan("com.example.animal.mapper") // 扫描Mapper接口
public class AnimalApplication {
    public static void main(String[] args) {
        SpringApplication.run(AnimalApplication.class, args);
    }
}