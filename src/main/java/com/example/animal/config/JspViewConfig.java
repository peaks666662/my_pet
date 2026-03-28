package com.example.animal.config;

import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;
import org.springframework.web.servlet.view.InternalResourceViewResolver;
import org.springframework.web.servlet.view.JstlView;

@Configuration
public class JspViewConfig {
    @Bean
    public InternalResourceViewResolver jspViewResolver() {
        InternalResourceViewResolver resolver = new InternalResourceViewResolver();
        resolver.setPrefix("/WEB-INF/jsp/"); // JSP文件的前缀路径
        resolver.setSuffix(".jsp"); // JSP文件的后缀
        resolver.setViewClass(JstlView.class); // 支持JSTL标签
        return resolver;
    }
}