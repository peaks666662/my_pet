<%@ page contentType="text/html;charset=UTF-8" language="java" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <title>修改流浪动物信息</title>
    <style>
        /* 全局样式：天青色主调 + 柔和布局 */
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: "微软雅黑", sans-serif;
        }
        body {
            background-color: #f5faf9; /* 浅天青背景 */
            padding: 50px 0;
        }
        .form-container {
            width: 500px;
            margin: 0 auto;
            background-color: #fff;
            padding: 30px 40px;
            border-radius: 12px;
            box-shadow: 0 4px 12px rgba(72, 201, 176, 0.15); /* 天青色阴影 */
        }
        .form-container h2 {
            text-align: center;
            color: #2c7a6d; /* 深天青色标题 */
            margin-bottom: 25px;
            font-weight: 600;
        }
        .form-group {
            margin-bottom: 20px;
        }
        .form-group label {
            display: inline-block;
            width: 80px;
            text-align: right;
            margin-right: 15px;
            color: #555;
            font-size: 14px;
        }
        .form-group input,
        .form-group select {
            width: 280px;
            padding: 10px 12px;
            border: 1px solid #48C9B0; /* 天青色边框 */
            border-radius: 6px;
            outline: none;
            font-size: 14px;
            transition: border-color 0.3s;
        }
        .form-group input:focus,
        .form-group select:focus {
            border-color: #2c7a6d; /* 深天青聚焦色 */
            box-shadow: 0 0 0 2px rgba(72, 201, 176, 0.2);
        }
        /* 照片区域样式 */
        .photo-group {
            margin: 25px 0;
        }
        .photo-group p {
            margin-bottom: 10px;
            color: #555;
            font-size: 14px;
        }
        .photo-group img {
            width: 120px;
            height: 120px;
            object-fit: cover;
            border: 2px solid #48C9B0;
            border-radius: 8px;
            margin: 0 15px 10px 0;
        }
        .photo-group input[type="file"] {
            border: none;
            padding: 0;
            font-size: 13px;
        }
        /* 按钮样式 */
        .btn-group {
            text-align: center;
            margin-top: 30px;
        }
        .btn {
            padding: 10px 25px;
            border-radius: 6px;
            border: none;
            cursor: pointer;
            font-size: 15px;
            margin: 0 10px;
            transition: all 0.3s;
        }
        .btn-submit {
            background-color: #48C9B0; /* 天青色提交按钮 */
            color: #fff;
        }
        .btn-submit:hover {
            background-color: #2c7a6d;
        }
        .btn-cancel {
            background-color: #e0e0e0;
            color: #555;
        }
        .btn-cancel:hover {
            background-color: #c8c8c8;
        }
    </style>
</head>
<body>
<div class="form-container">
    <h2>修改流浪动物信息</h2>
    <form action="/animal/update" method="post" enctype="multipart/form-data">
        <!-- 隐藏ID（修改时需要传ID） -->
        <input type="hidden" name="id" value="${animal.id}">

        <div class="form-group">
            <label for="animalName">昵称：</label>
            <input type="text" id="animalName" name="animalName" value="${animal.animalName}" required>
        </div>

        <div class="form-group">
            <label for="animalType">类型：</label>
            <!-- 和add页面一致的下拉栏 -->
            <select id="animalType" name="animalType" required>
                <option value="猫" ${animal.animalType == '猫' ? 'selected' : ''}>猫</option>
                <option value="狗" ${animal.animalType == '狗' ? 'selected' : ''}>狗</option>
                <option value="其他" ${animal.animalType == '其他' ? 'selected' : ''}>其他</option>
            </select>
        </div>

        <div class="form-group">
            <label for="age">年龄：</label>
            <input type="text" id="age" name="age" value="${animal.age}" required>
        </div>

        <div class="form-group">
            <label for="sterilizationStatus">绝育状态：</label>
            <!-- 和add页面一致的下拉栏 -->
            <select id="sterilizationStatus" name="sterilizationStatus" required>
                <option value="已绝育" ${animal.sterilizationStatus == '已绝育' ? 'selected' : ''}>已绝育</option>
                <option value="未绝育" ${animal.sterilizationStatus == '未绝育' ? 'selected' : ''}>未绝育</option>
            </select>
        </div>

        <div class="form-group">
            <label for="healthStatus">健康状态：</label>
            <!-- 和add页面一致的下拉栏 -->
            <select id="healthStatus" name="healthStatus" required>
                <option value="健康" ${animal.healthStatus == '健康' ? 'selected' : ''}>健康</option>
                <option value="亚健康" ${animal.healthStatus == '亚健康' ? 'selected' : ''}>亚健康</option>
                <option value="生病" ${animal.healthStatus == '生病' ? 'selected' : ''}>生病</option>
            </select>
        </div>

        <div class="form-group">
            <label for="adoptStatus">领养状态：</label>
            <!-- 和add页面一致的下拉栏 -->
            <select id="adoptStatus" name="adoptStatus" required>
                <option value="已领养" ${animal.adoptStatus == '已领养' ? 'selected' : ''}>已领养</option>
                <option value="待领养" ${animal.adoptStatus == '待领养' ? 'selected' : ''}>待领养</option>
            </select>
        </div>

        <div class="photo-group">
            <p>当前照片：</p>
            <img src="${animal.photoPath}" alt="动物照片">
            <p>修改照片：</p>
            <input type="file" name="photo" accept="image/*">
        </div>

        <div class="btn-group">
            <button type="submit" class="btn btn-submit">提交修改</button>
            <button type="button" class="btn btn-cancel" onclick="history.back()">取消</button>
        </div>
    </form>
</div>
</body>
</html>