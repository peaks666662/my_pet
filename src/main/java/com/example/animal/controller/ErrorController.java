package com.example.animal.controller;

import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;

/**
 * 错误页面Controller
 */
@Controller
@RequestMapping("/error")
public class ErrorController {

    /**
     * 403权限不足页面
     */
    @GetMapping("/403")
    public String forbidden() {
        return "error/403";
    }

    /**
     * 404页面未找到
     */
    @GetMapping("/404")
    public String notFound() {
        return "error/404";
    }

    /**
     * 500服务器错误
     */
    @GetMapping("/500")
    public String serverError() {
        return "error/500";
    }
}
