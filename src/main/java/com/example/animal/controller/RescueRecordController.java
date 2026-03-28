package com.example.animal.controller;

import com.example.animal.common.RequireRole;
import com.example.animal.common.Result;
import com.example.animal.common.UserRole;
import com.example.animal.entity.RescueRecord;
import com.example.animal.entity.User;
import com.example.animal.service.RescueRecordService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.multipart.MultipartFile;

import javax.servlet.http.HttpSession;
import java.io.File;
import java.io.IOException;
import java.util.List;
import java.util.UUID;

/**
 * 救助记录Controller
 * 处理动物救助相关功能
 */
@Controller
@RequestMapping("/rescue")
public class RescueRecordController {

    @Autowired
    private RescueRecordService rescueRecordService;

    /**
     * 救助记录列表
     */
    @GetMapping("/list")
    public String rescueList(@RequestParam(required = false) String status, Model model) {
        List<RescueRecord> records;
        if (status != null && !status.isEmpty()) {
            records = rescueRecordService.getByStatus(status);
        } else {
            records = rescueRecordService.getByStatus(null);
        }
        model.addAttribute("records", records);
        model.addAttribute("currentStatus", status);
        return "rescue/list";
    }

    /**
     * 救助详情
     */
    @GetMapping("/detail/{id}")
    public String rescueDetail(@PathVariable Integer id, Model model) {
        RescueRecord record = rescueRecordService.getDetail(id);
        model.addAttribute("record", record);
        return "rescue/detail";
    }

    /**
     * 跳转添加救助记录页面
     */
    @GetMapping("/add")
    @RequireRole(UserRole.VOLUNTEER)
    public String toAddPage() {
        return "rescue/add";
    }

    /**
     * 提交救助信息（志愿者可用）
     */
    @PostMapping("/add")
    @RequireRole(UserRole.VOLUNTEER)
    public String addRecord(RescueRecord record,
                            @RequestParam(value = "photos", required = false) MultipartFile[] photos,
                            HttpSession session) throws IOException {
        User loginUser = (User) session.getAttribute("loginUser");
        record.setOperatorId(loginUser.getId());

        // 处理多图片上传
        if (photos != null && photos.length > 0) {
            String uploadPath = System.getProperty("user.dir") + "/src/main/webapp/upload/rescue/";
            File uploadDir = new File(uploadPath);
            if (!uploadDir.exists()) {
                uploadDir.mkdirs();
            }

            StringBuilder pathBuilder = new StringBuilder();
            for (MultipartFile photo : photos) {
                if (!photo.isEmpty()) {
                    String fileName = UUID.randomUUID() + "_" + photo.getOriginalFilename();
                    photo.transferTo(new File(uploadPath + fileName));
                    if (pathBuilder.length() > 0) {
                        pathBuilder.append(",");
                    }
                    pathBuilder.append("/upload/rescue/").append(fileName);
                }
            }
            record.setPhotoPath(pathBuilder.toString());
        }

        rescueRecordService.addRecord(record);
        return "redirect:/rescue/list";
    }

    /**
     * 跳转编辑页面
     */
    @GetMapping("/edit/{id}")
    @RequireRole(UserRole.ADMIN)
    public String toEditPage(@PathVariable Integer id, Model model) {
        RescueRecord record = rescueRecordService.getById(id);
        model.addAttribute("record", record);
        return "rescue/edit";
    }

    /**
     * 更新救助记录
     */
    @PostMapping("/update")
    @RequireRole(UserRole.ADMIN)
    public String updateRecord(RescueRecord record) {
        rescueRecordService.updateRecord(record);
        return "redirect:/rescue/detail/" + record.getId();
    }

    /**
     * 更新救助状态
     */
    @PostMapping("/updateStatus")
    @ResponseBody
    @RequireRole(UserRole.VOLUNTEER)
    public Result<?> updateStatus(@RequestParam Integer id, @RequestParam String status) {
        boolean success = rescueRecordService.updateStatus(id, status);
        return success ? Result.success("状态更新成功") : Result.fail("更新失败");
    }

    /**
     * 删除救助记录（仅超级管理员）
     */
    @GetMapping("/delete/{id}")
    @ResponseBody
    @RequireRole(UserRole.SUPER_ADMIN)
    public Result<?> deleteRecord(@PathVariable Integer id) {
        boolean success = rescueRecordService.deleteRecord(id);
        return success ? Result.success("删除成功") : Result.fail("删除失败");
    }

    /**
     * 查看动物的救助记录
     */
    @GetMapping("/animal/{animalId}")
    public String animalRescueRecord(@PathVariable Integer animalId, Model model) {
        RescueRecord record = rescueRecordService.getByAnimalId(animalId);
        model.addAttribute("record", record);
        return "rescue/animal";
    }
}
