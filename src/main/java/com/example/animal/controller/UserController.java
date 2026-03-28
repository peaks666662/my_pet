package com.example.animal.controller;

import com.example.animal.entity.User;
import com.example.animal.service.UserService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;

import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpSession;

@Controller
@RequestMapping("/user")
public class UserController {

    @Autowired
    private UserService userService;

    // 1. 跳转到登录页面（GET请求）
    @GetMapping("/login")
    public String toLogin() {
        return "user/login"; // 对应登录页的jsp
    }

    // 2. 处理登录请求（POST请求，唯一的login方法）
    @PostMapping("/login")
    public String login(
            @RequestParam String username,
            @RequestParam String password,
            HttpServletRequest request, // 也可以直接用HttpSession
            Model model
    ) {
        // 调用service登录
        User user = userService.login(username, password);
        if (user != null) {
            // 存入session（关键：前端能获取${session.loginUser}）
            HttpSession session = request.getSession();
            session.setAttribute("loginUser", user);
            // 登录成功跳转到动物列表页
            return "redirect:/animal/list";
        } else {
            // 登录失败，返回登录页并提示错误
            model.addAttribute("errorMsg", "用户名或密码错误");
            return "user/login";
        }
    }

    // 3. 跳转到注册页面（如果有）
    @GetMapping("/register")
    public String toRegister() {
        return "user/register";
    }

    // 4. 处理注册请求（如果有）
    @PostMapping("/register")
    public String register(User user) {
        boolean success = userService.register(user);
        if (success) {
            return "redirect:/user/login";
        } else {
            return "redirect:/user/register";
        }
    }

    // 5. 退出登录（如果有）
    @GetMapping("/logout")
    public String logout(HttpSession session) {
        session.invalidate(); // 清空session
        return "redirect:/user/login";
    }
}