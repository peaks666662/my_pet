package com.example.animal.config;

import org.springframework.context.annotation.Configuration;
import org.springframework.security.config.annotation.web.builders.HttpSecurity;
import org.springframework.security.config.annotation.web.configuration.EnableWebSecurity;
import org.springframework.security.config.annotation.web.configuration.WebSecurityConfigurerAdapter;
import org.springframework.security.crypto.password.NoOpPasswordEncoder;
import org.springframework.context.annotation.Bean;
import org.springframework.security.crypto.password.PasswordEncoder;

@Configuration
@EnableWebSecurity
public class SecurityConfig extends WebSecurityConfigurerAdapter {

    // 关键：改用明文密码编码器（适配你的明文密码逻辑，仅开发/测试用）
    @Bean
    public PasswordEncoder passwordEncoder() {
        return NoOpPasswordEncoder.getInstance();
    }

    // 移除「内存用户」配置（因为你用数据库用户+自定义登录逻辑，无需内存用户）
    // 注：删除原有的userDetailsService() Bean

    // 安全规则配置：放行自定义登录/注册，关闭默认登录页，解决403问题
    @Override
    protected void configure(HttpSecurity http) throws Exception {
        http
                // 1. 关闭CSRF（避免表单提交被拦截）
                .csrf().disable()
                // 2. 权限规则：放行所有自定义登录/注册/静态资源
                .authorizeRequests()
                .antMatchers("/user/**", "/static/**", "/css/**", "/js/**", "/images/**").permitAll()
                .antMatchers("/animal/list").permitAll() // 临时放行跳转页，测试用
                .anyRequest().permitAll() // 开发阶段全放行，避免权限拦截
                .and()
                // 3. 禁用Spring Security默认登录/登出（关键：避免和自定义登录冲突）
                .formLogin().disable()
                .logout().disable()
                // 4. 禁用会话固定保护（避免Session异常）
                .sessionManagement().sessionFixation().none();
    }
}