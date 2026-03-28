<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<html>
<head>
    <title>我的领养申请</title>
    <style>
        /* 全局样式：页面背景+字体统一 */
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

        /* 页面容器：白色背景+阴影+圆角 */
        .page-container {
            max-width: 1200px;
            margin: 0 auto;
            background-color: #fff;
            border-radius: 8px;
            box-shadow: 0 2px 12px rgba(0,0,0,0.05);
            padding: 20px;
        }

        /* 标题样式 */
        .page-title {
            font-size: 22px;
            color: #2f4050;
            margin-bottom: 20px;
            font-weight: 600;
            border-bottom: 1px solid #f0f2f5;
            padding-bottom: 10px;
        }

        /* 返回按钮样式 */
        .back-btn {
            display: inline-block;
            padding: 6px 12px;
            background-color: #409eff;
            color: #fff;
            text-decoration: none;
            border-radius: 4px;
            margin-bottom: 15px;
            font-size: 14px;
        }
        .back-btn:hover {
            background-color: #3a8ee6;
        }

        /* 表格样式：规整排版 */
        .apply-table {
            width: 100%;
            border-collapse: collapse;
            font-size: 14px;
        }
        .apply-table th, .apply-table td {
            padding: 12px 16px;
            text-align: left;
            border-bottom: 1px solid #f0f2f5;
        }
        .apply-table th {
            background-color: #f8f9fa;
            color: #666;
            font-weight: 600;
        }
        .apply-table tr:hover {
            background-color: #f8f9fa;
        }

        /* 状态标签样式：区分不同状态 */
        .status-tag {
            padding: 2px 8px;
            border-radius: 4px;
            font-size: 12px;
            color: #fff;
        }
        .status-pending {
            background-color: #e6a23c;
        }
        .status-approved {
            background-color: #67c23a;
        }
        .status-rejected {
            background-color: #f56c6c;
        }

        /* 空数据提示 */
        .empty-tip {
            text-align: center;
            padding: 40px 0;
            color: #999;
            font-size: 14px;
        }
    </style>
</head>
<body>
<div class="page-container">
    <!-- 标题+返回按钮 -->
    <div style="display: flex; justify-content: space-between; align-items: center;">
        <h1 class="page-title">我的领养申请</h1>
        <a href="/animal/list" class="back-btn">返回动物列表</a>
    </div>

    <!-- 领养申请表格 -->
    <table class="apply-table">
        <thead>
        <tr>
            <th>序号</th>
            <th>动物名称</th>
            <th>申请时间</th>
            <th>状态</th>
            <th>操作</th>
        </tr>
        </thead>
        <tbody>
        <!-- 循环展示申请数据 -->
        <c:forEach items="${applies}" var="apply" varStatus="status">
            <tr>
                <td>${status.index + 1}</td>
                <td>${apply.animalName}</td>
                <td>${apply.applyTime}</td>
                <td>
                    <c:choose>
                        <c:when test="${apply.applyStatus == 'PENDING'}">
                            <span class="status-tag status-pending">待审核</span>
                        </c:when>
                        <c:when test="${apply.applyStatus == 'APPROVED'}">
                            <span class="status-tag status-approved">已通过</span>
                        </c:when>
                        <c:when test="${apply.applyStatus == 'REJECTED'}">
                            <span class="status-tag status-rejected">已拒绝</span>
                        </c:when>
                    </c:choose>
                </td>
                <td>
                    <a href="/apply/detail/${apply.id}" style="color: #409eff; text-decoration: none;">查看详情</a>
                </td>
            </tr>
        </c:forEach>

        <!-- 无数据时的提示 -->
        <c:if test="${empty applies}">
            <tr>
                <td colspan="5" class="empty-tip">暂无领养申请，快去申请领养小动物吧~</td>
            </tr>
        </c:if>
        </tbody>
    </table>
</div>
</body>
</html>