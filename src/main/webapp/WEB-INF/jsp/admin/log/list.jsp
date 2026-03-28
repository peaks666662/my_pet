<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>操作日志 - 管理后台</title>
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }
        body { font-family: 'Microsoft YaHei', sans-serif; background: #f5f5f5; padding: 20px; }
        .container { max-width: 1200px; margin: 0 auto; }
        h1 { color: #333; margin-bottom: 20px; }
        .nav-links { margin-bottom: 20px; }
        .nav-links a { margin-right: 15px; color: #3498db; text-decoration: none; }
        .table-container { background: white; border-radius: 10px; padding: 20px; box-shadow: 0 2px 10px rgba(0,0,0,0.1); }
        table { width: 100%; border-collapse: collapse; }
        th, td { padding: 12px; text-align: left; border-bottom: 1px solid #eee; font-size: 14px; }
        th { background: #f8f9fa; color: #333; }
        .change-type { padding: 3px 10px; border-radius: 15px; font-size: 12px; }
        .type-adopt { background: #d4edda; color: #155724; }
        .type-health { background: #fff3cd; color: #856404; }
        .type-other { background: #e2e3e5; color: #383d41; }
        .old-value { color: #e74c3c; text-decoration: line-through; }
        .new-value { color: #27ae60; font-weight: bold; }
        .pagination { margin-top: 20px; text-align: center; }
        .pagination a { display: inline-block; padding: 8px 15px; margin: 0 5px; border: 1px solid #ddd; border-radius: 5px; text-decoration: none; color: #333; }
        .pagination a.active { background: #3498db; color: white; border-color: #3498db; }
    </style>
</head>
<body>
    <div class="container">
        <div class="nav-links">
            <a href="/animal/list">← 返回动物列表</a>
            <a href="/admin/apply/list">申请审核</a>
            <a href="/admin/followup/pending">回访管理</a>
        </div>
        
        <h1>操作日志</h1>
        
        <div class="table-container">
            <table>
                <thead>
                    <tr>
                        <th>时间</th>
                        <th>动物ID</th>
                        <th>变更类型</th>
                        <th>变更内容</th>
                        <th>操作人</th>
                        <th>原因</th>
                    </tr>
                </thead>
                <tbody>
                    <c:forEach items="${logs}" var="log">
                        <tr>
                            <td><fmt:formatDate value="${log.changeTime}" pattern="yyyy-MM-dd HH:mm:ss"/></td>
                            <td>
                                <a href="/animal/detail/${log.animalId}">#${log.animalId}</a>
                            </td>
                            <td>
                                <span class="change-type 
                                    <c:if test='${log.changeType == "ADOPT_STATUS"}'>type-adopt</c:if>
                                    <c:if test='${log.changeType == "HEALTH_STATUS"}'>type-health</c:if>
                                    <c:if test='${log.changeType == "OTHER"}'>type-other</c:if>
                                ">
                                    <c:choose>
                                        <c:when test="${log.changeType == 'ADOPT_STATUS'}">领养状态</c:when>
                                        <c:when test="${log.changeType == 'HEALTH_STATUS'}">健康状态</c:when>
                                        <c:when test="${log.changeType == 'LOCATION'}">位置变更</c:when>
                                        <c:otherwise>其他</c:otherwise>
                                    </c:choose>
                                </span>
                            </td>
                            <td>
                                <span class="old-value">${log.oldValue}</span>
                                →
                                <span class="new-value">${log.newValue}</span>
                            </td>
                            <td>${log.operatorName} (${log.operatorRole})</td>
                            <td>${log.changeReason}</td>
                        </tr>
                    </c:forEach>
                    <c:if test="${empty logs}">
                        <tr><td colspan="6" style="text-align: center; color: #999;">暂无日志记录</td></tr>
                    </c:if>
                </tbody>
            </table>
            
            <c:if test="${totalPages > 1}">
                <div class="pagination">
                    <c:if test="${currentPage > 1}">
                        <a href="?page=${currentPage - 1}">上一页</a>
                    </c:if>
                    <c:forEach begin="1" end="${totalPages}" var="i">
                        <a href="?page=${i}" class="${i == currentPage ? 'active' : ''}">${i}</a>
                    </c:forEach>
                    <c:if test="${currentPage < totalPages}">
                        <a href="?page=${currentPage + 1}">下一页</a>
                    </c:if>
                </div>
            </c:if>
        </div>
    </div>
</body>
</html>
