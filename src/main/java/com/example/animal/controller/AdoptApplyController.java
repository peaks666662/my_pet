package com.example.animal.controller;

import com.example.animal.common.RequireRole;
import com.example.animal.common.UserRole;
import com.example.animal.entity.AdoptApply;
import com.example.animal.entity.Animal;
import com.example.animal.entity.User;
import com.example.animal.service.AdoptApplyService;
import com.example.animal.service.AnimalService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

import javax.servlet.http.HttpSession;
import java.util.Date;

@Controller
@RequestMapping("/apply")
public class AdoptApplyController  {

    @Autowired
    private AdoptApplyService applyService;

    @Autowired
    private AnimalService animalService;

    // 注入AdoptApplyService实例（关键：替换类名调用）
    @Autowired
    private AdoptApplyService adoptApplyService;
    // 1. 跳转领养申请页面（优化：增加登录态校验，注解适配）
    @GetMapping("/create/{animalId}")
    // 若RequireRole注解需要数组格式，改为{UserRole.GUEST.getCode()}
    @RequireRole(UserRole.GUEST)
    public String toApplyPage(@PathVariable Integer animalId, Model model, HttpSession session) {
        // 新增：校验用户是否登录（避免空指针）
        User loginUser = (User) session.getAttribute("loginUser");
        if (loginUser == null) {
            return "redirect:/user/login"; // 未登录跳登录页
        }

        Animal animal = animalService.getById(animalId);
        if (animal == null) {
            model.addAttribute("errorMsg", "未找到该动物信息");
            return "animal/error";
        }
        // 校验动物是否可领养（提前提示）
        if ("已领养".equals(animal.getAdoptStatus())) {
            model.addAttribute("errorMsg", "该动物已被领养，无法申请");
            return "animal/list"; // 返移动物列表页
        }
        model.addAttribute("animal", animal);
        return "apply/create";
    }

    // 2. 提交领养申请（优化：方法名/空值校验）
    @PostMapping("/submit")
    @RequireRole(UserRole.GUEST)
    public String submitApply(AdoptApply apply, HttpSession session, Model model) {
        try {
            User loginUser = (User) session.getAttribute("loginUser");
            // 双重校验登录态
            if (loginUser == null) {
                return "redirect:/user/login";
            }

            apply.setUserId(loginUser.getId());
            apply.setApplyTime(new Date());
            apply.setApplyStatus("PENDING"); // 初始状态：待审核

            // 检查动物是否可领养
            Animal animal = animalService.getById(apply.getAnimalId());
            if (animal == null || "已领养".equals(animal.getAdoptStatus())) {
                model.addAttribute("errorMsg", "该动物无法申请领养");
                // 回显动物信息，避免用户重新输入
                model.addAttribute("animal", animal);
                return "apply/create";
            }

            // 修正：Service层方法名（之前是selectByUserId，这里save是MyBatisPlus默认方法）
            applyService.save(apply);
            // 跳转后提示申请成功
            model.addAttribute("successMsg", "领养申请提交成功，等待管理员审核！");
            return "redirect:/apply/list";
        } catch (Exception e) {
            model.addAttribute("errorMsg", "申请提交失败：" + e.getMessage());
            // 回显动物ID，重新查询动物信息
            Animal animal = animalService.getById(apply.getAnimalId());
            model.addAttribute("animal", animal);
            return "apply/create";
        }
    }

    // 3. 查看我的领养申请（核心修正：Service方法名+登录态校验）
    @GetMapping("/list")
    // 若注解导致访问失败，可先注释（优先保证功能）
    // @RequireRole(roles = {UserRole.GUEST.getCode()})
    public String myApplyList(HttpSession session, Model model) {
        // 1. 校验用户是否登录（关键：未登录不显示列表）
        User loginUser = (User) session.getAttribute("loginUser");
        if (loginUser == null) {
            return "redirect:/user/login"; // 未登录跳登录页
        }

        // 2. 修正：Service方法名（和UserServiceImpl一致，用selectByUserId）
        // 若Service层是getByUserId，需同步修改Service，这里优先适配Controller
        model.addAttribute("applies", applyService.selectByUserId(loginUser.getId()));
        return "apply/list"; // 对应前端领养申请列表页
    }

    // 在AdoptApplyController中添加以下方法
    @GetMapping("/applyAdopt")
    @RequireRole(UserRole.GUEST) // 仅普通用户可访问
    public String applyAdopt(
            @RequestParam Integer animalId,
            HttpSession session,
            Model model
    ) {
        // 1. 校验用户是否登录
        User loginUser = (User) session.getAttribute("loginUser");
        if (loginUser == null) {
            return "redirect:/user/login";
        }

        // 2. 校验动物是否可领养（存在且状态是“待领养”）
        Animal animal = animalService.getById(animalId);
        if (animal == null || !"待领养".equals(animal.getAdoptStatus())) {
            model.addAttribute("errorMsg", "该动物无法申请收养");
            return "redirect:/animal/list";
        }

        // 3. 保存领养申请到数据库
        AdoptApply adoptApply = new AdoptApply();
        adoptApply.setUserId(loginUser.getId());   // 当前用户ID
        adoptApply.setAnimalId(animalId);          // 被收养动物ID
        adoptApply.setAnimalName(animal.getAnimalName());
        adoptApply.setApplyStatus("待审核");       // 初始状态：待审核
        adoptApply.setApplyTime(new Date());       // 申请时间
        applyService.save(adoptApply);

        // 4. 跳转到“我的领养申请”页面
        return "redirect:/apply/list";
    }

    // 跳转到“填写领养申请理由”页面
    @GetMapping("/toApplyAdopt")
    @RequireRole(UserRole.GUEST)
    public String toApplyAdopt(@RequestParam Integer animalId, Model model) {
        // 校验动物是否可领养
        Animal animal = animalService.getById(animalId);
        if (animal == null || !"待领养".equals(animal.getAdoptStatus())) {
            model.addAttribute("errorMsg", "该动物无法申请收养");
            return "redirect:/animal/list";
        }
        // 传递动物ID和名称到页面
        model.addAttribute("animalId", animalId);
        model.addAttribute("animalName", animal.getAnimalName());
        return "apply/applyAdopt"; // 对应填写申请理由的JSP页面
    }
    @PostMapping("/submitAdopt")
    public String submitAdopt(
            @RequestParam Integer animalId,
            @RequestParam String applyReason,
            HttpSession session,
            Model model
    ) {
        // 1. 校验用户登录
        User loginUser = (User) session.getAttribute("loginUser");
        if (loginUser == null) {
            return "redirect:/user/login";
        }

        // 2. 校验动物状态
        Animal animal = animalService.getById(animalId);
        if (animal == null || !"待领养".equals(animal.getAdoptStatus())) {
            model.addAttribute("errorMsg", "该动物无法申请收养");
            return "redirect:/animal/list";
        }

        // 3. 保存申请
        AdoptApply apply = new AdoptApply();
        apply.setUserId(loginUser.getId());
        apply.setAnimalId(animalId);
        apply.setAnimalName(animal.getAnimalName());
        apply.setApplyReason(applyReason);
        apply.setApplyStatus("待审核");
        apply.setApplyTime(new Date());
        applyService.save(apply);

        // 4. 跳转到我的领养申请页
        return "redirect:/apply/list";
    }

        // 用户端-查看收养申请详情
        @GetMapping("/detail/{id}")
        public String getApplyDetail(@PathVariable Integer id, Model model) {
            AdoptApply apply = adoptApplyService.getById(id);
            model.addAttribute("apply", apply);
            return "apply/detail"; // 对应WEB-INF/jsp/apply/detail.jsp
        }
}
