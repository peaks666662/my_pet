<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<html>
<head>
    <title>申请详情 - 动物救助平台</title>
    <link rel="stylesheet" href="/static/css/style.css">
</head>
<body>
<div class="container">
    <h1>领养申请详情</h1>
    <a href="/apply/list" class="btn btn-secondary">返回列表</a>

    <div class="detail-card">
        <h3>动物信息</h3>
        <p>名称：${animal.animalName}</p>
        <p>类型：${animal.animalType}</p>
        <p>年龄：${animal.age}</p>

        <h3>申请信息</h3>
        <p>申请时间：${apply.applyTime}</p>
        <p>申请状态：
            <c:choose>
                <c:when test="${apply.applyStatus == 'PENDING'}">待审核</c:when>
                <c:when test="${apply.applyStatus == 'APPROVED'}">
                    <span class="status-approved">已通过</span>
                </c:when>
                <c:when test="${apply.applyStatus == 'REJECTED'}">
                    <span class="status-rejected">已拒绝</span>
                </c:when>
            </c:choose>
        </p>

        <c:if test="${not empty apply.reviewTime}">
            <p>审核时间：${apply.reviewTime}</p>
        </c:if>

        <c:if test="${not empty apply.reviewOpinion}">
            <p>审核意见：${apply.reviewOpinion}</p>
        </c:if>

        <h3>申请人信息</h3>
        <p>联系电话：${apply.phone}</p>
        <p>居住地址：${apply.address}</p>
        <p>领养理由：${apply.applyReason}</p>
        <p>居住条件：${apply.livingCondition}</p>
    </div>
</div>
</body>
</html>