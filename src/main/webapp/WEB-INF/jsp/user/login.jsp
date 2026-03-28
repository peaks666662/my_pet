<%@ page contentType="text/html;charset=UTF-8" language="java" isELIgnored="false" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>校园流浪动物平台 - 登录</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css">
    <style>
        /* 原有样式完全保留，无需修改 */
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }
        body {
            background: linear-gradient(135deg, #ffe6f2 0%, #ffc8dd 50%, #ffafcc 100%);
            min-height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
            font-family: "Microsoft YaHei", "PingFang SC", sans-serif;
        }
        .login-card {
            background: white;
            padding: 40px 30px;
            border-radius: 20px;
            box-shadow: 0 10px 30px rgba(255, 175, 204, 0.4);
            width: 100%;
            max-width: 420px;
            position: relative;
            overflow: hidden;
        }
        .login-card::before {
            content: "";
            position: absolute;
            top: 0;
            left: 0;
            width: 100%;
            height: 8px;
            background: linear-gradient(90deg, #ff8fab, #ffc2d1);
        }
        .login-title {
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
        .login-title i {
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
        .btn-login {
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
        .btn-login:hover {
            background: linear-gradient(90deg, #ff6b9e, #d63384);
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(255, 107, 158, 0.3);
        }
        .btn-login:active {
            transform: translateY(0);
        }
        .alert-danger {
            background-color: #fff0f5;
            border-color: #ffc2d1;
            color: #d63384;
            border-radius: 10px;
            padding: 12px 16px;
            margin-bottom: 25px;
            font-size: 14px;
        }
        .register-link {
            text-align: center;
            margin-top: 20px;
            color: #666;
            font-size: 14px;
        }
        .register-link a {
            color: #ff8fab;
            text-decoration: none;
            font-weight: 500;
            transition: color 0.3s ease;
        }
        .register-link a:hover {
            color: #d63384;
            text-decoration: underline;
        }
        .login-footer {
            text-align: center;
            margin-top: 25px;
            font-size: 12px;
            color: #999;
        }
    </style>
</head>
<body>
<div class="login-card">
    <div class="login-title">
        <i class="bi bi-heart-fill"></i>
        校园流浪动物领养平台
    </div>

    <!-- 错误提示保留，无需修改 -->
    <c:if test="${not empty error}">
        <div class="alert alert-danger" role="alert">
            <i class="bi bi-exclamation-circle"></i> ${error}
        </div>
    </c:if>

    <!-- 核心修改1：action改为自定义的/user/login，匹配Controller的接口 -->
    <!-- 核心修改2：删除多余的CSRF令牌（未集成Spring Security时无需） -->
    <form method="post" action="/user/login">
        <div class="mb-3">
            <label class="form-label">
                <i class="bi bi-person-fill"></i> 用户名
            </label>
            <!-- 核心修改3：添加value="${username}"，实现用户名回显 -->
            <input type="text" class="form-control" name="username" value="${username}" placeholder="请输入用户名" required>
        </div>
        <div class="mb-3">
            <label class="form-label">
                <i class="bi bi-lock-fill"></i> 密码
            </label>
            <input type="password" class="form-control" name="password" placeholder="请输入密码" required>
        </div>
        <button type="submit" class="btn btn-login">
            <i class="bi bi-box-arrow-in-right"></i> 登录
        </button>
    </form>

    <div class="register-link">
        还没有账号？<a href="/user/register">立即注册</a>
    </div>

    <div class="login-footer">
        🐱 以爱之名，守护流浪毛孩子 🐶
    </div>
</div>
</body>
</html>