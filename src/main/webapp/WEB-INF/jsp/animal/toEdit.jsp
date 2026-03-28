<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<html>
<head>
    <title>修改流浪动物信息</title>
    <style>
        /* 全局样式统一 */
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: "微软雅黑", sans-serif;
        }
        body {
            background-color: #f5f7fa;
            padding: 20px;
        }
        /* 页面容器 */
        .form-container {
            max-width: 600px;
            margin: 0 auto;
            background-color: #fff;
            border-radius: 8px;
            box-shadow: 0 2px 12px rgba(0,0,0,0.05);
            padding: 25px;
        }
        /* 标题 */
        .form-title {
            font-size: 20px;
            color: #2f4050;
            margin-bottom: 20px;
            border-bottom: 1px solid #f0f2f5;
            padding-bottom: 10px;
        }
        /* 表单行 */
        .form-row {
            margin-bottom: 15px;
            display: flex;
            align-items: center;
        }
        .form-row label {
            width: 100px;
            text-align: right;
            margin-right: 15px;
            color: #666;
        }
        .form-row input, .form-row select, .form-row textarea {
            flex: 1;
            padding: 8px 10px;
            border: 1px solid #ddd;
            border-radius: 4px;
            font-size: 14px;
        }
        /* 照片区域 */
        .photo-area {
            margin-top: 15px;
            padding-left: 115px; /* 和表单对齐 */
        }
        .photo-area img {
            width: 120px;
            height: 120px;
            object-fit: cover;
            border: 1px solid #eee;
            border-radius: 4px;
            margin-bottom: 10px;
        }
        /* 按钮区域 */
        .btn-group {
            margin-top: 20px;
            padding-left: 115px;
        }
        .btn {
            padding: 8px 16px;
            border: none;
            border-radius: 4px;
            cursor: pointer;
            font-size: 14px;
            margin-right: 10px;
        }
        .btn-submit {
            background-color: #409eff;
            color: #fff;
        }
        .btn-submit:hover {
            background-color: #3a8ee6;
        }
        .btn-cancel {
            background-color: #f5f7fa;
            color: #666;
        }
        .btn-cancel:hover {
            background-color: #eee;
        }
        /* 错误提示 */
        .error-msg {
            color: #f56c6c;
            font-size: 13px;
            margin-left: 115px;
            margin-bottom: 10px;
        }
    </style>
</head>
<body>
<div class="form-container">
    <h2 class="form-title">修改流浪动物信息</h2>

    <!-- 错误提示（可选） -->
    <c:if test="${not empty errorMsg}">
        <p class="error-msg">${errorMsg}</p>
    </c:if>

    <!-- 编辑表单：必须加enctype处理文件上传 -->
    <form action="${pageContext.request.contextPath}/animal/update"
          method="post"
          enctype="multipart/form-data">
        <!-- 隐藏域：传递动物ID（后端用来定位要更新的记录） -->
        <input type="hidden" name="id" value="${animal.id}">

        <!-- 昵称 -->
        <div class="form-row">
            <label>昵称:</label>
            <input type="text" name="animalName" value="${animal.animalName}" required>
        </div>

        <!-- 类型 -->
        <div class="form-row">
            <label>类型:</label>
            <select name="animalType" required>
                <option value="猫" ${animal.animalType == '猫' ? 'selected' : ''}>猫</option>
                <option value="狗" ${animal.animalType == '狗' ? 'selected' : ''}>狗</option>
                <option value="其他" ${animal.animalType == '其他' ? 'selected' : ''}>其他</option>
            </select>
        </div>

        <!-- 年龄 -->
        <div class="form-row">
            <label>年龄:</label>
            <input type="text" name="age" value="${animal.age}" required>
        </div>

        <!-- 绝育状态 -->
        <div class="form-row">
            <label>绝育状态:</label>
            <select name="sterilizationStatus" required>
                <option value="已绝育" ${animal.sterilizationStatus == '已绝育' ? 'selected' : ''}>已绝育</option>
                <option value="未绝育" ${animal.sterilizationStatus == '未绝育' ? 'selected' : ''}>未绝育</option>
            </select>
        </div>

        <!-- 健康状态 -->
        <div class="form-row">
            <label>健康状态:</label>
            <select name="healthStatus" required>
                <option value="健康" ${animal.healthStatus == '健康' ? 'selected' : ''}>健康</option>
                <option value="待治疗" ${animal.healthStatus == '待治疗' ? 'selected' : ''}>待治疗</option>
                <option value="康复中" ${animal.healthStatus == '康复中' ? 'selected' : ''}>康复中</option>
            </select>
        </div>

        <!-- 领养状态 -->
        <div class="form-row">
            <label>领养状态:</label>
            <select name="adoptStatus" required>
                <option value="待领养" ${animal.adoptStatus == '待领养' ? 'selected' : ''}>待领养</option>
                <option value="已领养" ${animal.adoptStatus == '已领养' ? 'selected' : ''}>已领养</option>
            </select>
        </div>

        <!-- 照片上传区域 -->
        <div class="photo-area">
            <label>当前照片:</label>
            <br>
            <img src="${animal.photoPath}" alt="${animal.animalName}的照片">
            <br>
            <label>修改照片:</label>
            <input type="file" name="photoFile" accept="image/jpg,image/png,image/jpeg">
            <p style="font-size:12px; color:#999; margin-top:5px;">支持JPG/PNG格式，建议尺寸不超过500KB</p>
        </div>

        <!-- 提交按钮 -->
        <div class="btn-group">
            <button type="submit" class="btn btn-submit">提交修改</button>
            <button type="button" class="btn btn-cancel" onclick="location.href='/animal/list'">取消</button>
        </div>
    </form>
</div>
</body>
</html>