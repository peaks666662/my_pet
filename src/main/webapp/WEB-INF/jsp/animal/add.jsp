<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>新增流浪动物 - 校园流浪动物救助平台</title>
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }
        body { font-family: "Microsoft YaHei", sans-serif; padding: 20px; }
        .form-container { max-width: 600px; margin: 0 auto; }
        .form-title { margin-bottom: 20px; padding-bottom: 10px; border-bottom: 1px solid #eee; }
        .form-group { margin-bottom: 15px; }
        .form-group label { display: block; margin-bottom: 5px; font-weight: 500; }
        .form-group input, .form-group select, .form-group textarea {
            width: 100%; padding: 8px 10px; border: 1px solid #ddd;
            border-radius: 4px; font-size: 14px;
        }
        .form-group textarea { height: 100px; resize: vertical; }
        .btn-group { margin-top: 20px; display: flex; gap: 10px; }
        .btn {
            padding: 8px 20px; border: none; border-radius: 4px;
            cursor: pointer; font-size: 14px;
        }
        .btn-submit { background-color: #28a745; color: white; }
        .btn-back { background-color: #6c757d; color: white; }
    </style>
</head>
<body>
<div class="form-container">
    <h2 class="form-title">新增流浪动物信息</h2>

    <form action="${pageContext.request.contextPath}/animal/add" method="post" enctype="multipart/form-data">
        <div class="form-group">
            <label for="animalName">动物昵称 *</label>
            <input type="text" id="animalName" name="animalName" required placeholder="请输入动物昵称">
        </div>

        <div class="form-group">
            <label for="animalType">动物类型 *</label>
            <select id="animalType" name="animalType" required>
                <option value="">请选择类型</option>
                <option value="猫">猫</option>
                <option value="狗">狗</option>
                <option value="其他">其他</option>
            </select>
        </div>

        <div class="form-group">
            <label for="age">年龄 *</label>
            <input type="text" id="age" name="age" required placeholder="例如：1岁、3个月">
        </div>

        <div class="form-group">
            <label for="sterilizationStatus">绝育状态 *</label>
            <select id="sterilizationStatus" name="sterilizationStatus" required>
                <option value="">请选择状态</option>
                <option value="已绝育">已绝育</option>
                <option value="未绝育">未绝育</option>
            </select>
        </div>

        <div class="form-group">
            <label for="healthStatus">健康状态 *</label>
            <select id="healthStatus" name="healthStatus" required>
                <option value="">请选择状态</option>
                <option value="健康">健康</option>
                <option value="轻微伤病">轻微伤病</option>
                <option value="严重伤病">严重伤病</option>
            </select>
        </div>

        <div class="form-group">
            <label for="adoptStatus">领养状态 *</label>
            <select id="adoptStatus" name="adoptStatus" required>
                <option value="可领养" selected>可领养</option>
                <option value="已领养">已领养</option>
            </select>
        </div>

        <%-- 正确写法：name="animalPhoto" --%>
        <div>
            <label>动物照片</label>
            <input type="file" name="animalPhoto" accept="image/*">
        </div>

        <div class="form-group">
            <label for="description">备注说明</label>
            <textarea id="description" name="description" placeholder="请输入动物的其他信息（可选）"></textarea>
        </div>

        <div class="btn-group">
            <button type="submit" class="btn btn-submit">提交保存</button>
            <button type="button" class="btn btn-back" onclick="location.href='${pageContext.request.contextPath}/animal/list'">返回列表</button>
        </div>
    </form>
</div>
</body>
</html>