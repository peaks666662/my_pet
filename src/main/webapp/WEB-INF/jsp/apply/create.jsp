<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<html>
<head>
    <title>申请领养 - 动物救助平台</title>
    <link rel="stylesheet" href="/static/css/style.css">
</head>
<body>
<div class="container">
    <h1>申请领养：${animal.animalName}</h1>

    <c:if test="${not empty errorMsg}">
        <div class="error">${errorMsg}</div>
    </c:if>

    <form action="/apply/submit" method="post">
        <input type="hidden" name="animalId" value="${animal.id}">

        <div class="form-group">
            <label>动物信息</label>
            <p>名称：${animal.animalName}</p>
            <p>类型：${animal.animalType}</p>
            <p>年龄：${animal.age}</p>
            <p>当前状态：${animal.adoptStatus}</p>
        </div>

        <div class="form-group">
            <label for="applyReason">领养理由</label>
            <textarea id="applyReason" name="applyReason" rows="5" required></textarea>
        </div>

        <div class="form-group">
            <label for="livingCondition">居住条件</label>
            <textarea id="livingCondition" name="livingCondition" rows="3" required></textarea>
        </div>

        <div class="form-group">
            <label for="phone">联系电话</label>
            <input type="tel" id="phone" name="phone" required>
        </div>

        <div class="form-group">
            <label for="address">居住地址</label>
            <input type="text" id="address" name="address" required>
        </div>

        <button type="submit" class="btn">提交申请</button>
        <a href="/animal/detail/${animal.id}" class="btn btn-secondary">返回详情</a>
    </form>
</div>
</body>
</html>