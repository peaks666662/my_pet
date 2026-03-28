package com.example.animal.controller;

import com.example.animal.common.UserRole;
import com.example.animal.entity.Animal;
import com.example.animal.entity.User;
import com.example.animal.service.AnimalService;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.multipart.MultipartFile;

import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpSession;
import java.io.File;
import java.io.IOException;
import java.util.Date;
import java.util.List;
import java.util.UUID;

@Controller
@RequestMapping("/animal")
public class AnimalController {

    private static final Logger logger = LoggerFactory.getLogger(AnimalController.class);

    @Autowired
    private AnimalService animalService;

    // ========== 动物列表页（保留，优化异常处理） ==========
    @GetMapping("/list")
    public String animalList(Model model,
                             @RequestParam(required = false) String keyword,
                             @RequestParam(required = false) String type,
                             @RequestParam(required = false) String status,
                             HttpServletRequest request) {
        try {
            String realKeyword = keyword == null ? "" : keyword.trim();
            String realType = type == null || "所有动物类型".equals(type) ? "" : type.trim();
            String realStatus = status == null || "所有领养状态".equals(status) ? "" : status.trim();

            // 调用Service查询过滤后的列表
            List<Animal> animalList = animalService.listByFilter(realKeyword, realType, realStatus);

            model.addAttribute("animalList", animalList);
            model.addAttribute("keyword", realKeyword);
            model.addAttribute("type", realType);
            model.addAttribute("status", realStatus);

            // 处理登录用户信息
            HttpSession session = request.getSession();
            User loginUser = (User) session.getAttribute("loginUser");
            if (loginUser != null) {
                model.addAttribute("loginUsername", loginUser.getUsername());
                String roleCode = loginUser.getUserRole();
                String roleName = "游客";
                if (roleCode != null) {
                    try {
                        UserRole userRole = UserRole.fromCode(roleCode);
                        roleName = userRole.getName();
                    } catch (Exception e) {
                        logger.warn("解析角色失败，roleCode={}", roleCode, e);
                    }
                }
                model.addAttribute("loginRoleName", roleName);
            } else {
                model.addAttribute("loginUsername", "未登录");
                model.addAttribute("loginRoleName", "游客");
            }

            return "animal/list";
        } catch (Exception e) {
            logger.error("查询动物列表异常", e);
            model.addAttribute("errorMsg", "查询列表失败：" + e.getMessage());
            return "animal/list";
        }
    }

    // ========== 跳转到新增动物页面（保留） ==========
    @GetMapping("/add")
    public String animalAdd(Model model) {
        try {
            model.addAttribute("animal", new Animal());
            return "animal/add";
        } catch (Exception e) {
            logger.error("跳转新增动物页异常", e);
            model.addAttribute("errorMsg", "跳转新增页失败：" + e.getMessage());
            return "animal/add";
        }
    }

    // ========== 新增：处理新增动物的提交（解决405错误） ==========
    @PostMapping("/add")
    public String addAnimal(
            Animal animal,
            @RequestParam(value = "photoFile", required = false) MultipartFile photoFile,
            HttpServletRequest request,
            Model model
    ) {
        try {
            // 1. 处理照片上传（和update逻辑一致）
            if (photoFile != null && !photoFile.isEmpty()) {
                String uploadPath = request.getServletContext().getRealPath("/upload/");
                File uploadDir = new File(uploadPath);
                if (!uploadDir.exists()) uploadDir.mkdirs();

                String fileName = UUID.randomUUID() + "_" + photoFile.getOriginalFilename();
                File destFile = new File(uploadDir, fileName);
                photoFile.transferTo(destFile);
                animal.setPhotoPath("/upload/" + fileName);
            }

            // 2. 补充创建/更新时间
            animal.setCreateTime(new Date());
            animal.setUpdateTime(new Date());

            // 3. 保存到数据库
            animalService.save(animal);
            return "redirect:/animal/list";
        } catch (IOException e) {
            logger.error("新增动物-照片上传失败", e);
            model.addAttribute("errorMsg", "照片上传失败：" + e.getMessage());
            model.addAttribute("animal", animal); // 回显表单数据
            return "animal/add";
        } catch (Exception e) {
            logger.error("新增动物异常", e);
            model.addAttribute("errorMsg", "新增失败：" + e.getMessage());
            model.addAttribute("animal", animal);
            return "animal/add";
        }
    }
    // ========== 动物详情页（保留，优化提示） ==========
    @GetMapping("/detail/{id}")
    public String animalDetail(@PathVariable("id") Integer id, Model model) {
        try {
            Animal animal = animalService.getById(id);
            if (animal == null) {
                model.addAttribute("errorMsg", "未找到ID为" + id + "的动物信息");
                return "animal/error"; // 确保WEB-INF/jsp/animal/error.jsp存在
            }
            model.addAttribute("animal", animal);
            return "animal/detail"; // 确保WEB-INF/jsp/animal/detail.jsp存在
        } catch (Exception e) {
            logger.error("查询动物详情异常，id={}", id, e);
            model.addAttribute("errorMsg", "查询详情失败：" + e.getMessage());
            return "animal/error";
        }
    }

    // ========== 跳转到编辑页面（合并重复方法，唯一映射） ==========
    // 删除原有的animalToEdit方法，只保留这一个toEdit方法
    @GetMapping("/toEdit")
    public String toEdit(@RequestParam("id") Integer id, Model model) {
        try {
            Animal animal = animalService.getById(id);
            if (animal == null) {
                model.addAttribute("errorMsg", "未找到ID为" + id + "的动物信息");
                return "animal/error";
            }
            model.addAttribute("animal", animal);
            return "animal/toEdit"; // 统一视图路径：对应WEB-INF/jsp/animal/toEdit.jsp
        } catch (Exception e) {
            logger.error("跳转编辑页异常，id={}", id, e);
            model.addAttribute("errorMsg", "跳转编辑页失败：" + e.getMessage());
            return "animal/error";
        }
    }

    // ========== 删除动物（修复Service方法名：deleteById → removeById） ==========
    @GetMapping("/delete/{id}")
    public String animalDelete(@PathVariable("id") Integer id) {
        try {
            // MyBatisPlus默认删除方法是removeById，而非deleteById
            animalService.removeById(id);
            return "redirect:/animal/list";
        } catch (Exception e) {
            logger.error("删除动物异常，id={}", id, e);
            return "redirect:/animal/list?error=删除失败：" + e.getMessage();
        }
    }

    // ========== 领养动物（修复Service方法名：update → updateById） ==========
    @GetMapping("/adopt/{id}")
    public String animalAdopt(@PathVariable("id") Integer id) {
        try {
            Animal animal = animalService.getById(id);
            if (animal != null) {
                animal.setAdoptStatus("已领养");
                // MyBatisPlus默认更新方法是updateById
                animalService.updateById(animal);
            }
            return "redirect:/animal/list";
        } catch (Exception e) {
            logger.error("领养动物异常，id={}", id, e);
            return "redirect:/animal/list?error=领养失败：" + e.getMessage();
        }
    }

    // ========== 退出登录（保留） ==========
    @GetMapping("/logout")
    public String logout(HttpServletRequest request) {
        HttpSession session = request.getSession();
        session.removeAttribute("loginUser");
        session.invalidate();
        return "redirect:/user/login";
    }

    // ========== 处理修改提交（POST /animal/update） ==========
    @PostMapping("/update")
    public String update(
            Animal animal,
            @RequestParam(value = "photoFile", required = false) MultipartFile photoFile,
            HttpServletRequest request,
            Model model // 新增Model用于传递错误提示
    ) {
        try {
            // 1. 处理照片上传（如果用户选择了新照片）
            if (photoFile != null && !photoFile.isEmpty()) {
                String uploadPath = request.getServletContext().getRealPath("/upload/");
                File uploadDir = new File(uploadPath);
                if (!uploadDir.exists()) {
                    uploadDir.mkdirs();
                }

                // 生成唯一文件名避免重复
                String fileName = UUID.randomUUID() + "_" + photoFile.getOriginalFilename();
                File destFile = new File(uploadDir, fileName);

                photoFile.transferTo(destFile);
                animal.setPhotoPath("/upload/" + fileName);
            }

            // 2. 更新动物信息到数据库
            animalService.updateById(animal);

            // 3. 重定向回列表页
            return "redirect:/animal/list";
        } catch (IOException e) {
            logger.error("照片上传失败", e);
            model.addAttribute("errorMsg", "照片上传失败：" + e.getMessage());
            model.addAttribute("animal", animal); // 回显表单数据
            return "animal/toEdit";
        } catch (Exception e) {
            logger.error("更新动物信息异常", e);
            model.addAttribute("errorMsg", "更新失败：" + e.getMessage());
            model.addAttribute("animal", animal); // 回显表单数据
            return "animal/toEdit";
        }
    }

    // ========== 私有方法：创建上传目录（保留） ==========
    private void createUploadDir() {
        File uploadDir = new File("uploads/animal");
        boolean isCreated = uploadDir.mkdirs();
        if (isCreated) {
            logger.info("上传目录创建成功：{}", uploadDir.getAbsolutePath());
        } else {
            if (uploadDir.exists()) {
                logger.info("上传目录已存在：{}", uploadDir.getAbsolutePath());
            } else {
                logger.error("上传目录创建失败：{}", uploadDir.getAbsolutePath());
            }
        }
    }
}