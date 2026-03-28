<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<html>
<head>
    <title>提交领养申请</title>
    <style>
        .form-container {
            max-width: 600px;
            margin: 20px auto;
            padding: 25px;
            background: #fff;
            border-radius: 8px;
            box-shadow: 0 2px 12px rgba(0,0,0,0.05);
        }
        .form-title {
            font-size: 20px;
            color: #2f4050;
            border-bottom: 1px solid #f0f2f5;
            padding-bottom: 10px;
            margin-bottom: 20px;
        }
        .form-row {
            margin-bottom: 15px;
        }
        .form-row label {
            display: block;
            margin-bottom: 5px;
            color: #666;
        }
        .form-row textarea {
            width: 100%;
            padding: 8px 10px;
            border: 1px solid #ddd;
            border-radius: 4px;
            min-height: 100px;
        }
        .btn {
            padding: 8px 16px;
            border: none;
            border-radius: 4px;
            background: #409eff;
            color: #fff;
            cursor: pointer;
        }
        .btn:hover {
            background: #3a8ee6;
        }
    </style>
</head>
<body>
<div class="form-container">
    <h2 class="form-title">申请领养：${animalName}</h2>
    <form action="${pageContext.request.contextPath}/apply/submitAdopt" method="post">
        <!-- 隐藏域：传递动物ID -->
        <input type="hidden" name="animalId" value="${animalId}">
        <!-- 申请理由填写框 -->
        <div class="form-row">
            <label>申请理由：</label>
            <textarea name="applyReason" required placeholder="请说明您想收养这只动物的原因..."></textarea>
        </div>
        <button type="submit" class="btn">提交申请</button>
    </form>
</div>
</body>
</html>