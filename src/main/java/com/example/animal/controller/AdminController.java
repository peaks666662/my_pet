package com.example.animal.controller;

import com.example.animal.common.RequireRole;
import com.example.animal.common.Result;
import com.example.animal.common.UserRole;
import com.example.animal.entity.*;
import com.example.animal.service.*;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

import javax.servlet.http.HttpSession;
import java.util.Date;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

/**
 * 管理后台Controller
 * 处理领养审核、回访管理、日志查看等管理功能
 */
@Controller
@RequestMapping("/admin")
@RequireRole(UserRole.SUPER_ADMIN)
public class AdminController {

    // 1. 注入HttpSession（解决“无法解析session”报错）
    @Autowired
    private HttpSession session;

    // 2. 注入AdoptApplyService（解决“无法解析adoptApplyService”报错）
    @Autowired
    private AdoptApplyService adoptApplyService;

    @Autowired
    private AdoptApplyService applyService;
    
    @Autowired
    private AdoptFollowUpService followUpService;
    
    @Autowired
    private AdoptAgreementService agreementService;
    
    @Autowired
    private StatusChangeLogService logService;
    
    @Autowired
    private AnimalService animalService;

    // ==================== 领养申请审核 ====================

    /**
     * 领养申请列表（管理员查看所有申请）
     */
    @GetMapping("/apply/list")
    @RequireRole(UserRole.ADMIN)
    public String applyList(Model model) {
        List<AdoptApply> applies = applyService.getAllApplies();
        model.addAttribute("applies", applies);
        return "admin/apply/list";
    }

    /**
     * 领养申请详情
     */
    @GetMapping("/apply/detail/{id}")
    @RequireRole(UserRole.ADMIN)
    public String applyDetail(@PathVariable Integer id, Model model) {
        AdoptApply apply = applyService.getApplyDetail(id);
        model.addAttribute("apply", apply);
        return "admin/apply/detail";
    }

    /**
     * 审核通过
     */
    @PostMapping("/apply/approve")
    @ResponseBody
    @RequireRole(UserRole.ADMIN)
    public Result<?> approveApply(@RequestParam Integer id, 
                                   @RequestParam String reviewOpinion,
                                   HttpSession session) {
        User loginUser = (User) session.getAttribute("loginUser");
        AdoptApply apply = new AdoptApply();
        apply.setId(id);
        apply.setApplyStatus("APPROVED");
        apply.setReviewOpinion(reviewOpinion);
        apply.setReviewerId(loginUser.getId());
        apply.setReviewTime(new Date());
        
        int result = applyService.updateApplyStatus(apply);
        if (result > 0) {
            // 审核通过后，更新动物状态为已领养
            AdoptApply fullApply = applyService.getApplyDetail(id);
            if (fullApply != null) {
                Animal animal = animalService.getById(fullApply.getAnimalId());
                if (animal != null) {
                    String oldStatus = animal.getAdoptStatus();
                    animal.setAdoptStatus("已领养");
                    animalService.updateById(animal);
                    
                    // 记录状态变更日志
                    logService.logChange(animal.getId(), "ADOPT_STATUS", "adopt_status",
                            oldStatus, "已领养", "领养申请审核通过", loginUser, null);
                    
                    // 自动创建回访计划
                    followUpService.createFollowUpPlan(id, fullApply.getAnimalId(), fullApply.getUserId());
                    
                    // 自动生成领养协议
                    agreementService.generateAgreement(id);
                }
            }
            return Result.success("审核通过");
        }
        return Result.fail("审核失败");
    }

    /**
     * 审核拒绝
     */
    @PostMapping("/apply/reject")
    @ResponseBody
    @RequireRole(UserRole.ADMIN)
    public Result<?> rejectApply(@RequestParam Integer id, 
                                  @RequestParam String reviewOpinion,
                                  HttpSession session) {
        User loginUser = (User) session.getAttribute("loginUser");
        AdoptApply apply = new AdoptApply();
        apply.setId(id);
        apply.setApplyStatus("REJECTED");
        apply.setReviewOpinion(reviewOpinion);
        apply.setReviewerId(loginUser.getId());
        apply.setReviewTime(new Date());
        
        int result = applyService.updateApplyStatus(apply);
        return result > 0 ? Result.success("已拒绝") : Result.fail("操作失败");
    }

    // ==================== 回访管理 ====================

    /**
     * 待回访列表
     */
    @GetMapping("/followup/pending")
    @RequireRole(UserRole.ADMIN)
    public String pendingFollowUps(Model model) {
        List<AdoptFollowUp> pendingList = followUpService.getPendingFollowUps();
        List<AdoptFollowUp> overdueList = followUpService.getOverdueFollowUps();
        model.addAttribute("pendingList", pendingList);
        model.addAttribute("overdueList", overdueList);
        return "admin/followup/list";
    }

    /**
     * 记录回访结果
     */
    @PostMapping("/followup/complete")
    @ResponseBody
    @RequireRole(UserRole.ADMIN)
    public Result<?> completeFollowUp(@RequestBody AdoptFollowUp followUp, HttpSession session) {
        User loginUser = (User) session.getAttribute("loginUser");
        followUp.setFollowUpStatus("COMPLETED");
        followUp.setActualDate(new Date());
        followUp.setOperatorId(loginUser.getId());
        
        boolean success = followUpService.updateFollowUp(followUp);
        return success ? Result.success("回访记录已保存") : Result.fail("保存失败");
    }

    // ==================== 领养协议管理 ====================

    /**
     * 协议列表
     */
    @GetMapping("/agreement/list")
    @RequireRole(UserRole.ADMIN)
    public String agreementList(Model model) {
        // 这里可以添加协议列表查询逻辑
        model.addAttribute("agreements", null); // 临时占位
        return "admin/agreement/list";
    }

    /**
     * 协议详情
     */
    @GetMapping("/agreement/detail/{id}")
    @RequireRole(UserRole.ADMIN)
    public String agreementDetail(@PathVariable Integer id, Model model) {
        AdoptAgreement agreement = agreementService.getById(id);
        model.addAttribute("agreement", agreement);
        return "admin/agreement/detail";
    }

    /**
     * 救助站签署协议
     */
    @PostMapping("/agreement/sign")
    @ResponseBody
    @RequireRole(UserRole.ADMIN)
    public Result<?> stationSign(@RequestParam Integer id, @RequestParam String signature) {
        boolean success = agreementService.stationSign(id, signature);
        return success ? Result.success("签署成功") : Result.fail("签署失败");
    }

    // ==================== 状态变更日志 ====================

    /**
     * 日志列表
     */
    @GetMapping("/log/list")
    @RequireRole(UserRole.SUPER_ADMIN)
    public String logList(@RequestParam(defaultValue = "1") int page,
                          @RequestParam(defaultValue = "20") int size,
                          Model model) {
        List<StatusChangeLog> logs = logService.getAllWithPage(page, size);
        long total = logService.count();
        model.addAttribute("logs", logs);
        model.addAttribute("currentPage", page);
        model.addAttribute("totalPages", (total + size - 1) / size);
        return "admin/log/list";
    }

    /**
     * 查看动物的变更历史
     */
    @GetMapping("/log/animal/{animalId}")
    @RequireRole(UserRole.ADMIN)
    public String animalLogs(@PathVariable Integer animalId, Model model) {
        List<StatusChangeLog> logs = logService.getByAnimalId(animalId);
        Animal animal = animalService.getById(animalId);
        model.addAttribute("logs", logs);
        model.addAttribute("animal", animal);
        return "admin/log/animal";
    }

    // ==================== 删除操作（仅超级管理员） ====================

    /**
     * 删除动物（仅超级管理员）
     */
    @GetMapping("/animal/delete/{id}")
    @RequireRole(UserRole.SUPER_ADMIN)
    public String deleteAnimal(@PathVariable Integer id, HttpSession session) {
        User loginUser = (User) session.getAttribute("loginUser");
        Animal animal = animalService.getById(id);
        
        if (animal != null) {
            // 记录删除日志
            logService.logChange(id, "OTHER", "deleted", 
                    animal.getAnimalName(), "已删除", "动物信息被删除", loginUser, null);
            animalService.removeById(id);
        }
        return "redirect:/animal/list";
    }
    // 映射/admin/index请求
    @GetMapping("/index")
    public String adminIndex(Model model) {
        // 这里可以加你的业务逻辑（比如统计数据）
        // 示例：统计待审核申请数、总动物数
        int pendingApplyCount = applyService.list().stream()
                .filter(apply -> "PENDING".equals(apply.getApplyStatus()))
                .toList().size();
        int totalAnimalCount = animalService.list().size();

        model.addAttribute("pendingApplyCount", pendingApplyCount);
        model.addAttribute("totalAnimalCount", totalAnimalCount);

        // 返回视图名：对应WEB-INF/jsp/admin/index.jsp
        return "admin/index";
    }
    // 管理员端-收养申请详情（独立路径，不与用户端冲突）
    @GetMapping("/detail/{id}")
    public String getAdminApplyDetail(@PathVariable Integer id, Model model) {
        AdoptApply apply = adoptApplyService.getById(id);
        model.addAttribute("apply", apply);
        return "admin/apply/detail"; // 对应管理员端详情页
    }

    // 批准收养申请
    @PostMapping("/approve/{id}")
    @ResponseBody
    public Map<String, Object> approveApply(@PathVariable Integer id) {
        Map<String, Object> result = new HashMap<>();
        try {
            AdoptApply apply = new AdoptApply();
            apply.setId(id);
            apply.setApplyStatus("已批准");
            apply.setReviewTime(new Date());
            // 从Session获取当前登录管理员的ID（需确保登录时已存入Session）
            User loginAdmin = (User) session.getAttribute("loginUser");
            apply.setReviewerId(loginAdmin.getId());

            boolean success = adoptApplyService.updateById(apply);
            result.put("success", success);
            if (!success) result.put("msg", "批准失败，申请不存在");
        } catch (Exception e) {
            result.put("success", false);
            result.put("msg", "系统异常：" + e.getMessage());
        }
        return result;
    }

    // 拒绝收养申请
    @PostMapping("/reject/{id}")
    @ResponseBody
    public Map<String, Object> rejectApply(@PathVariable Integer id, @RequestBody Map<String, String> params) {
        Map<String, Object> result = new HashMap<>();
        try {
            AdoptApply apply = new AdoptApply();
            apply.setId(id);
            apply.setApplyStatus("已拒绝");
            apply.setReviewOpinion(params.get("reason"));
            apply.setReviewTime(new Date());

            User loginAdmin = (User) session.getAttribute("loginUser");
            apply.setReviewerId(loginAdmin.getId());

            boolean success = adoptApplyService.updateById(apply);
            result.put("success", success);
            if (!success) result.put("msg", "拒绝失败，申请不存在");
        } catch (Exception e) {
            result.put("success", false);
            result.put("msg", "系统异常：" + e.getMessage());
        }
        return result;
    }
}
