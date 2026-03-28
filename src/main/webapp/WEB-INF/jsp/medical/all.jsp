<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<html>
<head>
    <title>所有动物医疗记录汇总</title>
    <style>
        /* 复用现有样式，保持页面统一 */
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: "Microsoft YaHei", Arial, sans-serif;
        }
        body {
            background-color: #f5f7fa;
            color: #333;
            padding: 20px;
        }
        .container {
            max-width: 1200px;
            margin: 0 auto;
        }
        h1 {
            color: #2c3e50;
            margin-bottom: 24px;
            font-size: 24px;
            border-left: 4px solid #3498db;
            padding-left: 12px;
        }
        .btn-back {
            display: inline-block;
            padding: 8px 16px;
            background-color: #95a5a6;
            color: white;
            text-decoration: none;
            border-radius: 4px;
            margin-bottom: 20px;
        }
        .data-table {
            width: 100%;
            border-collapse: collapse;
            background-color: white;
            border-radius: 8px;
            overflow: hidden;
            box-shadow: 0 2px 10px rgba(0,0,0,0.05);
        }
        .data-table th {
            background-color: #2c3e50;
            color: white;
            padding: 14px 12px;
            text-align: left;
            font-weight: 500;
        }
        .data-table td {
            padding: 12px 12px;
            border-bottom: 1px solid #ecf0f1;
            color: #555;
        }
        .data-table tbody tr:nth-child(even) {
            background-color: #f8f9fa;
        }
        .data-table tbody tr:hover {
            background-color: #eef2f7;
        }
        .empty-tip {
            text-align: center;
            padding: 30px;
            color: #999;
            font-size: 16px;
        }
    </style>
</head>
<body>
<div class="container">
    <h1>所有动物医疗记录汇总</h1>
    <!-- 返回动物列表按钮 -->
    <a href="/animal/list" class="btn-back">返回动物列表</a>

    <!-- 医疗记录表格 -->
    <c:if test="${not empty records}">
        <table class="data-table">
            <thead>
            <tr>
                <th>动物名称</th>
                <th>记录日期</th>
                <th>记录类型</th>
                <th>就诊原因</th>
                <th>诊断结果</th>
                <th>操作人ID</th>
            </tr>
            </thead>
            <tbody>
            <c:forEach items="${records}" var="record">
                <tr>
                    <td>${record.animalName}</td>
                    <td>${record.recordDate}</td>
                    <!-- 记录类型转中文显示 -->
                    <td>
                        <c:choose>
                            <c:when test="${record.recordType == 'TREATMENT'}">看病治疗</c:when>
                            <c:when test="${record.recordType == 'VACCINE'}">疫苗接种</c:when>
                            <c:otherwise>${record.recordType}</c:otherwise>
                        </c:choose>
                    </td>
                    <td>${record.recordTitle}</td>
                    <td>${record.diagnosis}</td>
                    <td>${record.operatorId}</td>
                </tr>
            </c:forEach>
            </tbody>
        </table>
    </c:if>

    <!-- 无记录时的提示 -->
    <c:if test="${empty records}">
        <div class="empty-tip">暂无医疗记录</div>
    </c:if>
</div>
</body>
</html>