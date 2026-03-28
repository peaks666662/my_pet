<%@ page contentType="text/html;charset=UTF-8" language="java" isELIgnored="false" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>校园流浪动物平台 - 注册</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css">
    <style>
        /* 和登录页统一的粉色风格 */
        * { margin: 0; padding: 0; box-sizing: border-box; }
        body {
            background: linear-gradient(135deg, #ffe6f2 0%, #ffc8dd 50%, #ffafcc 100%);
            min-height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
            font-family: "Microsoft YaHei", "PingFang SC", sans-serif;
        }
        .register-card {
            background: white;
            padding: 40px 30px;
            border-radius: 20px;
            box-shadow: 0 10px 30px rgba(255, 175, 204, 0.4);
            width: 100%;
            max-width: 420px;
            position: relative;
            overflow: hidden;
        }
        .register-card::before {
            content: "";
            position: absolute;
            top: 0;
            left: 0;
            width: 100%;
            height: 8px;
            background: linear-gradient(90deg, #ff8fab, #ffc2d1);
        }
        .register-title {
            text-align: center;
            color: #d63384;
            margin-bottom: 30px;
            font-weight: 700;
            font-size: 24px;
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 10px;
        }
        .register-title i {
            font-size: 28px;
            color: #ff8fab;
        }
        .form-control {
            border-radius: 12px;
            padding: 14px 16px;
            margin-bottom: 20px;
            border: 1px solid #ffc2d1;
            transition: all 0.3s ease;
            font-size: 15px;
        }
        .form-control:focus {
            border-color: #ff8fab;
            box-shadow: 0 0 0 4px rgba(255, 143, 171, 0.2);
            outline: none;
        }
        .form-label {
            color: #d63384;
            font-weight: 500;
            margin-bottom: 8px;
            display: block;
            font-size: 15px;
        }
        .btn-register {
            width: 100%;
            padding: 14px;
            border-radius: 12px;
            background: linear-gradient(90deg, #ff8fab, #ff6b9e);
            border: none;
            color: white;
            font-size: 16px;
            font-weight: 600;
            transition: all 0.3s ease;
            margin-top: 10px;
        }
        .btn-register:hover {
            background: linear-gradient(90deg, #ff6b9e, #d63384);
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(255, 107, 158, 0.3);
        }
        .login-link {
            text-align: center;
            margin-top: 20px;
            color: #666;
            font-size: 14px;
        }
        .login-link a {
            color: #ff8fab;
            text-decoration: none;
            font-weight: 500;
            transition: color 0.3s ease;
        }
        .login-link a:hover {
            color: #d63384;
            text-decoration: underline;
        }
        .tip-text {
            font-size: 12px;
            color: #999;
            margin-top: -15px;
            margin-bottom: 10px;
        }
        .form-item { margin: 15px 0; }
        .form-item label { display: block; margin-bottom: 5px; }
        .form-item input, .form-item select { width: 100%; padding: 8px; box-sizing: border-box; }
        .btn { width: 100%; padding: 10px; background: #ff69b4; color: white; border: none; border-radius: 4px; cursor: pointer; }
    </style>
</head>
<body>
<div class="register-card">
    <div class="register-title">
        <i class="bi bi-pencil-square"></i>
        校园流浪动物领养平台 - 注册
    </div>

    <!-- 注册错误提示（如果有） -->
    <c:if test="${not empty error}">
        <div class="alert alert-danger" role="alert">
            <i class="bi bi-exclamation-circle"></i> ${error}
        </div>
    </c:if>

    <!-- 注册表单：无默认填充（去掉value属性） -->
    <form method="post" action="/user/register">
        <div class="mb-3">
            <label class="form-label">
                <i class="bi bi-person-fill"></i> 用户名
            </label>
            <input type="text" class="form-control" name="username" placeholder="请输入用户名（1-30字符）" required>
            <div class="tip-text">支持中英文、数字、下划线，不可重复</div>
        </div>
        <div class="mb-3">
            <label class="form-label">
                <i class="bi bi-lock-fill"></i> 密码
            </label>
            <input type="password" class="form-control" name="password" placeholder="请输入密码（至少6位）" required>
            <div class="tip-text">建议包含字母、数字、特殊字符</div>
        </div>

        <!-- 可选：补充学号（如果需要） -->
        <div class="mb-3">
            <label class="form-label">
                <i class="bi bi-id-card-fill"></i> 学号（可选）
            </label>
            <input type="text" class="form-control" name="studentId" placeholder="请输入学号（唯一）">
        </div>

        <!-- 新增：角色选择 -->
        <div class="form-item">
            <label>注册身份：</label>
            <select name="userRole"> <!-- 把name从“role”改为“userRole”，和后端User实体字段对齐 -->
                <option value="guest" selected>普通用户（领养人）</option> <!-- 对应枚举GUEST的code:guest -->
                <option value="volunteer">志愿者</option> <!-- 对应枚举VOLUNTEER的code:volunteer -->
                <option value="admin">管理员</option> <!-- 对应枚举ADMIN的code:admin -->
                <!-- 生产环境可隐藏管理员选项，仅内部使用 -->
                <!-- <option value="super_admin">超级管理员</option> -->
            </select>
        </div>
        <button type="submit" class="btn btn-register">
            <i class="bi bi-check-circle-fill"></i> 完成注册
        </button>
    </form>

    <!-- 跳转到登录页 -->
    <div class="login-link">
        已有账号？<a href="/user/login">立即登录</a>
    </div>
</div>
</body>
</html>