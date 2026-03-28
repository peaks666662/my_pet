package com.example.animal.controller;

import com.example.animal.common.RequireRole;
import com.example.animal.common.Result;
import com.example.animal.common.UserRole;
import com.example.animal.entity.Animal;
import com.example.animal.entity.MedicalRecord;
import com.example.animal.entity.User;
import com.example.animal.service.AnimalService;
import com.example.animal.service.MedicalRecordService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.multipart.MultipartFile;

import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpSession;
import java.io.File;
import java.io.IOException;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.UUID;

/**
 * 医疗记录Controller
 * 处理动物医疗档案相关功能
 */
@Controller
@RequestMapping("/medical")
public class MedicalRecordController {

    @Autowired
    private MedicalRecordService medicalRecordService;

    @Autowired
    private AnimalService animalService;

    /**
     * 查看动物的医疗档案
     */
    @GetMapping("/animal/{animalId}")
    public String animalMedicalRecords(@PathVariable Integer animalId, Model model) {
        List<MedicalRecord> records = medicalRecordService.getByAnimalId(animalId);
        model.addAttribute("records", records);
        model.addAttribute("animal", animalService.getById(animalId));
        model.addAttribute("animalId", animalId);
        return "medical/list";
    }

    /**
     * 跳转添加医疗记录页面
     */
    @GetMapping("/add")
    public String add(
            @RequestParam Integer animalId, // 接收动物ID（解决400错误）
            Model model
    ) {
        // 1. 校验动物是否存在
        Animal animal = animalService.getById(animalId);
        if (animal == null) {
            model.addAttribute("errorMsg", "未找到对应的动物");
            return "redirect:/animal/list";
        }

        // 2. 传递动物信息到页面（方便显示）
        model.addAttribute("animal", animal);
        model.addAttribute("animalId", animalId); // 传递ID到表单

        return "medical/add";
    }
    /**
     * 添加医疗记录
     */
    @PostMapping("/add") // 与JSP表单action保持一致
    @RequireRole(UserRole.VOLUNTEER) // 统一权限控制
    public String save(
            MedicalRecord medicalRecord,
            @RequestParam Integer animalId,
            @RequestParam(value = "prescriptionFile", required = false) MultipartFile prescriptionFile,
            @RequestParam(value = "reportFile", required = false) MultipartFile reportFile,
            HttpSession session,
            Model model
    ) throws IOException {
        // 1. 校验动物是否存在
        Animal animal = animalService.getById(animalId);
        if (animal == null) {
            model.addAttribute("errorMsg", "未找到对应的动物");
            return "medical/add"; // 回显错误信息
        }

        // 2. 设置操作人ID（从登录session中获取）
        User loginUser = (User) session.getAttribute("loginUser");
        if (loginUser == null) {
            model.addAttribute("errorMsg", "请先登录");
            return "medical/add";
        }
        medicalRecord.setOperatorId(loginUser.getId());
        medicalRecord.setAnimalId(animalId); // 关联动物ID

        // 3. 统一文件上传路径（与addRecord方法保持一致，避免路径混乱）
        String uploadPath = System.getProperty("user.dir") + "/src/main/webapp/upload/medical/";
        File uploadDir = new File(uploadPath);
        if (!uploadDir.exists()) {
            uploadDir.mkdirs(); // 不存在则创建目录
        }

        // 4. 处理处方单照片上传
        if (prescriptionFile != null && !prescriptionFile.isEmpty()) {
            String fileName = UUID.randomUUID() + "_" + prescriptionFile.getOriginalFilename();
            prescriptionFile.transferTo(new File(uploadPath + fileName));
            medicalRecord.setPrescriptionPath("/upload/medical/" + fileName); // 统一字段名
        }

        // 5. 处理诊断报告上传
        if (reportFile != null && !reportFile.isEmpty()) {
            String fileName = UUID.randomUUID() + "_" + reportFile.getOriginalFilename();
            reportFile.transferTo(new File(uploadPath + fileName));
            medicalRecord.setReportPath("/upload/medical/" + fileName); // 统一字段名
        }

        // 6. 保存记录
        medicalRecordService.save(medicalRecord);

        // 7. 保存后跳转到该动物的医疗记录列表（更合理的用户体验）
        return "redirect:/medical/animal/" + animalId;
    }

    /**
     * 跳转编辑页面
     */
    @GetMapping("/edit/{id}")
    public String toEditPage(@PathVariable Integer id, Model model) {
        // 查询医疗记录（此时参数类型匹配，不会报错）
        MedicalRecord record = medicalRecordService.getById(id);
        model.addAttribute("record", record);

        // （可选）查询对应的动物信息，传递到编辑页
        Animal animal = animalService.getById(record.getAnimalId());
        model.addAttribute("animal", animal);

        return "medical/edit"; // 跳转到编辑页
    }

    /**
     * 更新医疗记录
     */
    @PostMapping("/update")
    @RequireRole(UserRole.ADMIN)
    public String updateRecord(MedicalRecord record) {
        medicalRecordService.updateRecord(record);
        return "redirect:/medical/animal/" + record.getAnimalId();
    }

    /**
     * 删除医疗记录
     */
    @GetMapping("/delete/{id}")
    @ResponseBody
    @RequireRole(UserRole.SUPER_ADMIN)
    public Result<?> deleteRecord(@PathVariable Integer id) {
        MedicalRecord record = medicalRecordService.getById(id);
        if (record != null) {
            medicalRecordService.deleteRecord(id);
            return Result.success("删除成功");
        }
        return Result.fail("记录不存在");
    }

    /**
     * 需要复查提醒列表
     */
    @GetMapping("/followup/remind")
    @RequireRole(UserRole.ADMIN)
    public String followUpRemind(Model model) {
        List<MedicalRecord> records = medicalRecordService.getNeedFollowUp();
        model.addAttribute("records", records);
        return "medical/followup";
    }

    @PostMapping("/save")
    public String save(
            MedicalRecord medicalRecord,
            @RequestParam Integer animalId,
            @RequestParam("prescriptionFile") MultipartFile prescriptionFile,
            @RequestParam("diagnosisFile") MultipartFile diagnosisFile,
            HttpServletRequest request,
            Model model
    ) throws IOException {
        // 处理处方单照片上传
        if (!prescriptionFile.isEmpty()) {
            String uploadPath = request.getServletContext().getRealPath("/upload/medical/");
            File uploadDir = new File(uploadPath);
            if (!uploadDir.exists()) uploadDir.mkdirs(); // 不存在则创建目录
            String fileName = UUID.randomUUID() + "_" + prescriptionFile.getOriginalFilename();
            File destFile = new File(uploadDir, fileName);
            prescriptionFile.transferTo(destFile);
            medicalRecord.setPrescriptionPhoto("/upload/medical/" + fileName);
        }

        // 处理诊断报告上传
        if (!diagnosisFile.isEmpty()) {
            String uploadPath = request.getServletContext().getRealPath("/upload/medical/");
            File uploadDir = new File(uploadPath);
            if (!uploadDir.exists()) uploadDir.mkdirs();
            String fileName = UUID.randomUUID() + "_" + diagnosisFile.getOriginalFilename();
            File destFile = new File(uploadDir, fileName);
            diagnosisFile.transferTo(destFile);
            medicalRecord.setDiagnosisReport("/upload/medical/" + fileName);
        }

        // 关联动物ID
        medicalRecord.setAnimalId(animalId);
        // 保存医疗记录
        medicalRecordService.save(medicalRecord);

        return "redirect:/animal/list";
    }
    @PostMapping("/delete/{id}")
    @ResponseBody
    public Map<String, Object> deleteMedicalRecord(@PathVariable Integer id) {
        Map<String, Object> result = new HashMap<>();
        try {
            boolean isDeleted = medicalRecordService.removeById(id);
            if (isDeleted) {
                result.put("success", true);
                result.put("msg", "删除成功");
            } else {
                result.put("success", false);
                result.put("msg", "删除失败：该记录不存在");
            }
        } catch (Exception e) {
            result.put("success", false);
            result.put("msg", "删除失败：" + e.getMessage());
        }
        return result;
    }
    /**
     * 跳转到“所有动物医疗记录汇总页”
     */
    @GetMapping("/all")
    public String getAllMedicalRecords(Model model) {
        // 查询所有医疗记录（已关联动物名称）
        List<MedicalRecord> records = medicalRecordService.getAllWithAnimalName();
        model.addAttribute("records", records);
        // 跳转到汇总页JSP
        return "medical/all";
    }
}
