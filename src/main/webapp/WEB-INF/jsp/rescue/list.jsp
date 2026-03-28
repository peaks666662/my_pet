<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>救助记录列表</title>
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }
        body { font-family: 'Microsoft YaHei', sans-serif; background: #f5f5f5; padding: 20px; }
        .container { max-width: 1200px; margin: 0 auto; }
        .header { display: flex; justify-content: space-between; align-items: center; margin-bottom: 20px; }
        h1 { color: #333; }
        .back-link { color: #3498db; text-decoration: none; }
        .btn-add { padding: 10px 20px; background: #27ae60; color: white; text-decoration: none; border-radius: 5px; }
        .filter-bar { margin-bottom: 20px; }
        .filter-bar a { padding: 8px 15px; margin-right: 10px; background: white; border-radius: 5px; text-decoration: none; color: #333; }
        .filter-bar a.active { background: #3498db; color: white; }
        .table-container { background: white; border-radius: 10px; padding: 20px; box-shadow: 0 2px 10px rgba(0,0,0,0.1); }
        table { width: 100%; border-collapse: collapse; }
        th, td { padding: 12px; text-align: left; border-bottom: 1px solid #eee; }
        th { background: #f8f9fa; color: #333; }
        .status-badge { padding: 3px 10px; border-radius: 15px; font-size: 12px; }
        .status-found { background: #fff3cd; color: #856404; }
        .status-rescuing { background: #cce5ff; color: #004085; }
        .status-delivered { background: #d4edda; color: #155724; }
        .status-completed { background: #e2e3e5; color: #383d41; }
        .btn { padding: 5px 10px; border: none; border-radius: 3px; cursor: pointer; text-decoration: none; font-size: 12px; }
        .btn-view { background: #3498db; color: white; }
    </style>
</head>
<body>
    <div class="container">
        <div class="header">
            <div>
                <a href="/animal/list" class="back-link">← 返回动物列表</a>
                <h1>🆘 救助记录</h1>
            </div>
            <a href="/rescue/add" class="btn-add">+ 新增救助</a>
        </div>
        
        <div class="filter-bar">
            <a href="/rescue/list" class="${empty currentStatus ? 'active' : ''}">全部</a>
            <a href="/rescue/list?status=FOUND" class="${currentStatus == 'FOUND' ? 'active' : ''}">已发现</a>
            <a href="/rescue/list?status=RESCUING" class="${currentStatus == 'RESCUING' ? 'active' : ''}">救助中</a>
            <a href="/rescue/list?status=DELIVERED" class="${currentStatus == 'DELIVERED' ? 'active' : ''}">已送达</a>
            <a href="/rescue/list?status=COMPLETED" class="${currentStatus == 'COMPLETED' ? 'active' : ''}">已完成</a>
        </div>
        
        <div class="table-container">
            <table>
                <thead>
                    <tr>
                        <th>ID</th>
                        <th>发现时间</th>
                        <th>发现地点</th>
                        <th>发现人</th>
                        <th>状态</th>
                        <th>关联动物</th>
                        <th>操作</th>
                    </tr>
                </thead>
                <tbody>
                    <c:forEach items="${records}" var="record">
                        <tr>
                            <td>#${record.id}</td>
                            <td><fmt:formatDate value="${record.findTime}" pattern="yyyy-MM-dd HH:mm"/></td>
                            <td>${record.findLocation}</td>
                            <td>${record.finderName}</td>
                            <td>
                                <span class="status-badge 
                                    <c:if test='${record.rescueStatus == "FOUND"}'>status-found</c:if>
                                    <c:if test='${record.rescueStatus == "RESCUING"}'>status-rescuing</c:if>
                                    <c:if test='${record.rescueStatus == "DELIVERED"}'>status-delivered</c:if>
                                    <c:if test='${record.rescueStatus == "COMPLETED"}'>status-completed</c:if>
                                ">
                                    <c:choose>
                                        <c:when test="${record.rescueStatus == 'FOUND'}">已发现</c:when>
                                        <c:when test="${record.rescueStatus == 'RESCUING'}">救助中</c:when>
                                        <c:when test="${record.rescueStatus == 'DELIVERED'}">已送达</c:when>
                                        <c:when test="${record.rescueStatus == 'COMPLETED'}">已完成</c:when>
                                        <c:otherwise>${record.rescueStatus}</c:otherwise>
                                    </c:choose>
                                </span>
                            </td>
                            <td>
                                <c:if test="${record.animalId != null}">
                                    <a href="/animal/detail/${record.animalId}">#${record.animalId}</a>
                                </c:if>
                                <c:if test="${record.animalId == null}">-</c:if>
                            </td>
                            <td>
                                <a href="/rescue/detail/${record.id}" class="btn btn-view">详情</a>
                            </td>
                        </tr>
                    </c:forEach>
                    <c:if test="${empty records}">
                        <tr><td colspan="7" style="text-align: center; color: #999;">暂无救助记录</td></tr>
                    </c:if>
                </tbody>
            </table>
        </div>
    </div>
</body>
</html>
