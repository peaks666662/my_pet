package com.example.animal.config;

import com.example.animal.common.UserRole;

import com.example.animal.entity.User;
import org.apache.tomcat.util.descriptor.web.ErrorPage;
import org.springframework.boot.web.server.ErrorPageRegistry;
import org.springframework.context.annotation.Configuration;
import org.springframework.http.HttpStatus;
import org.springframework.web.servlet.HandlerInterceptor;
import org.springframework.web.servlet.config.annotation.InterceptorRegistry;
import org.springframework.web.servlet.config.annotation.ResourceHandlerRegistry;
import org.springframework.web.servlet.config.annotation.WebMvcConfigurer;

import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@Configuration
public class WebConfig implements WebMvcConfigurer {

    // 修改WebConfig中的addResourceHandlers方法
    @Override
    public void addResourceHandlers(ResourceHandlerRegistry registry) {
        // 动态获取项目上传目录（与AnimalController中上传路径保持一致）
        String uploadPath = System.getProperty("user.dir") + "/src/main/webapp/upload/";
        // 映射/upload/**路径到实际上传目录
        registry.addResourceHandler("/upload/**")
                .addResourceLocations("file:" + uploadPath); // 使用动态路径

        // 保留其他静态资源映射
        registry.addResourceHandler("/images/**")
                .addResourceLocations("classpath:/static/images/");
    }

    // 2. 配置拦截器（单独重写这个方法）
    @Override
    public void addInterceptors(InterceptorRegistry registry) {
        // 登录拦截器
        registry.addInterceptor(new LoginInterceptor())
                .addPathPatterns("/animal/**", "/apply/**", "/admin/**", "/medical/**", "/rescue/**")
                .excludePathPatterns("/user/login", "/user/register", "/animal/list", "/animal/detail/**");
        
        // 权限拦截器（必须在登录拦截器之后）
        registry.addInterceptor(new RoleInterceptor())
                .addPathPatterns("/**")
                .excludePathPatterns("/user/login", "/user/register", "/error/**", "/static/**", "/upload/**");
    }

    // 登录拦截器内部类
    public static class LoginInterceptor implements org.springframework.web.servlet.HandlerInterceptor {
        @Override
        public boolean preHandle(HttpServletRequest request, HttpServletResponse response, Object handler) throws Exception {
            Object loginUser = request.getSession().getAttribute("loginUser");
            if (loginUser == null) {
                // 未登录则跳转到登录页
                response.sendRedirect("/user/login");
                return false;
            }
            return true;
        }
    }

    // 在WebConfig类中添加RoleInterceptor内部类
    // 角色权限拦截器（结合UserRole枚举修改）
    public static class RoleInterceptor implements HandlerInterceptor {
        @Override
        public boolean preHandle(HttpServletRequest request, HttpServletResponse response, Object handler) throws Exception {
            User loginUser = (User) request.getSession().getAttribute("loginUser");
            if (loginUser == null) {
                return true; // 登录拦截器已处理
            }

            String requestURI = request.getRequestURI();
            String roleCode = loginUser.getUserRole();
            UserRole currentRole = UserRole.fromCode(roleCode); // 用枚举解析角色

            // 1. 管理员权限校验：/admin/开头的请求，需要ADMIN及以上权限
            if (requestURI.startsWith("/admin/") &&
                    !currentRole.hasPermission(UserRole.ADMIN)) {
                response.sendRedirect("/error/403");
                return false;
            }

            // 2. 超级管理员权限校验：/admin/log/开头的请求，需要SUPER_ADMIN权限
            if (requestURI.contains("/admin/log/") &&
                    !currentRole.hasPermission(UserRole.SUPER_ADMIN)) {
                response.sendRedirect("/error/403");
                return false;
            }

            // 3. 志愿者权限校验：/medical/add或/rescue/add，需要VOLUNTEER及以上权限
            if ((requestURI.startsWith("/medical/add") || requestURI.startsWith("/rescue/add")) &&
                    !currentRole.hasPermission(UserRole.VOLUNTEER)) {
                response.sendRedirect("/error/403");
                return false;
            }

            return true;
        }
    }


}