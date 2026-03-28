package com.example.animal.util;

import org.springframework.web.multipart.MultipartFile;
import java.io.File;
import java.io.IOException;
import java.util.UUID;

/**
 * 文件上传工具类（修正类名拼写）
 */
public class FileUpload {

    // 简单的文件上传方法示例
    public static String uploadFile(MultipartFile file, String uploadDir) throws IOException {
        if (file.isEmpty()) {
            throw new RuntimeException("上传文件为空");
        }
        // 生成唯一文件名（避免重名）
        String originalFilename = file.getOriginalFilename();
        String suffix = originalFilename.substring(originalFilename.lastIndexOf("."));
        String fileName = UUID.randomUUID() + suffix;
        // 创建上传目录
        File dir = new File(uploadDir);
        if (!dir.exists()) {
            dir.mkdirs();
        }
        // 保存文件
        File dest = new File(uploadDir + File.separator + fileName);
        file.transferTo(dest);
        return fileName; // 返回文件名（可用于保存到数据库）
    }
}