<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>回访管理 - 管理后台</title>
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }
        body { font-family: 'Microsoft YaHei', sans-serif; background: #f5f5f5; padding: 20px; }
        .container { max-width: 1200px; margin: 0 auto; }
        h1 { color: #333; margin-bottom: 20px; }
        .nav-links { margin-bottom: 20px; }
        .nav-links a { margin-right: 15px; color: #3498db; text-decoration: none; }
        .section { background: white; border-radius: 10px; padding: 20px; margin-bottom: 20px; box-shadow: 0 2px 10px rgba(0,0,0,0.1); }
        .section h2 { color: #333; margin-bottom: 15px; font-size: 18px; }
        .section h2.overdue { color: #e74c3c; }
        table { width: 100%; border-collapse: collapse; }
        th, td { padding: 12px; text-align: left; border-bottom: 1px solid #eee; }
        th { background: #f8f9fa; color: #333; }
        .type-badge { padding: 3px 10px; border-radius: 15px; font-size: 12px; }
        .type-one-week { background: #e8f8f5; color: #1abc9c; }
        .type-one-month { background: #fef9e7; color: #f39c12; }
        .type-three-month { background: #fdebed; color: #e74c3c; }
        .btn { padding: 6px 12px; border: none; border-radius: 5px; cursor: pointer; background: #3498db; color: white; }
        .btn:hover { background: #2980b9; }
        .empty-msg { text-align: center; color: #999; padding: 30px; }
    </style>
</head>
<body>
    <div class="container">
        <div class="nav-links">
            <a href="/animal/list">← 返回动物列表</a>
            <a href="/admin/apply/list">申请审核</a>
            <a href="/admin/log/list">操作日志</a>
        </div>
        
        <h1>回访管理</h1>
        
        <!-- 逾期未回访 -->
        <div class="section">
            <h2 class="overdue">⚠️ 逾期未回访 (${overdueList.size()})</h2>
            <c:choose>
                <c:when test="${not empty overdueList}">
                    <table>
                        <thead>
                            <tr>
                                <th>回访类型</th>
                                <th>动物</th>
                                <th>领养人</th>
                                <th>计划日期</th>
                                <th>逾期天数</th>
                                <th>操作</th>
                            </tr>
                        </thead>
                        <tbody>
                            <c:forEach items="${overdueList}" var="item">
                                <tr>
                                    <td>
                                        <span class="type-badge 
                                            <c:if test='${item.followUpType == "ONE_WEEK"}'>type-one-week</c:if>
                                            <c:if test='${item.followUpType == "ONE_MONTH"}'>type-one-month</c:if>
                                            <c:if test='${item.followUpType == "THREE_MONTH"}'>type-three-month</c:if>
                                        ">
                                            <c:choose>
                                                <c:when test="${item.followUpType == 'ONE_WEEK'}">1周回访</c:when>
                                                <c:when test="${item.followUpType == 'ONE_MONTH'}">1月回访</c:when>
                                                <c:when test="${item.followUpType == 'THREE_MONTH'}">3月回访</c:when>
                                                <c:otherwise>${item.followUpType}</c:otherwise>
                                            </c:choose>
                                        </span>
                                    </td>
                                    <td>${item.animal != null ? item.animal.animalName : '-'}</td>
                                    <td>${item.adopter != null ? item.adopter.username : '-'}</td>
                                    <td><fmt:formatDate value="${item.scheduledDate}" pattern="yyyy-MM-dd"/></td>
                                    <td style="color: #e74c3c; font-weight: bold;">
                                        逾期
                                    </td>
                                    <td>
                                        <button class="btn" onclick="completeFollowUp(${item.id})">完成回访</button>
                                    </td>
                                </tr>
                            </c:forEach>
                        </tbody>
                    </table>
                </c:when>
                <c:otherwise>
                    <div class="empty-msg">暂无逾期回访 ✓</div>
                </c:otherwise>
            </c:choose>
        </div>
        
        <!-- 待回访 -->
        <div class="section">
            <h2>📅 待回访 (${pendingList.size()})</h2>
            <c:choose>
                <c:when test="${not empty pendingList}">
                    <table>
                        <thead>
                            <tr>
                                <th>回访类型</th>
                                <th>动物</th>
                                <th>领养人</th>
                                <th>计划日期</th>
                                <th>操作</th>
                            </tr>
                        </thead>
                        <tbody>
                            <c:forEach items="${pendingList}" var="item">
                                <tr>
                                    <td>
                                        <span class="type-badge 
                                            <c:if test='${item.followUpType == "ONE_WEEK"}'>type-one-week</c:if>
                                            <c:if test='${item.followUpType == "ONE_MONTH"}'>type-one-month</c:if>
                                            <c:if test='${item.followUpType == "THREE_MONTH"}'>type-three-month</c:if>
                                        ">
                                            <c:choose>
                                                <c:when test="${item.followUpType == 'ONE_WEEK'}">1周回访</c:when>
                                                <c:when test="${item.followUpType == 'ONE_MONTH'}">1月回访</c:when>
                                                <c:when test="${item.followUpType == 'THREE_MONTH'}">3月回访</c:when>
                                                <c:otherwise>${item.followUpType}</c:otherwise>
                                            </c:choose>
                                        </span>
                                    </td>
                                    <td>${item.animal != null ? item.animal.animalName : '-'}</td>
                                    <td>${item.adopter != null ? item.adopter.username : '-'}</td>
                                    <td><fmt:formatDate value="${item.scheduledDate}" pattern="yyyy-MM-dd"/></td>
                                    <td>
                                        <button class="btn" onclick="completeFollowUp(${item.id})">完成回访</button>
                                    </td>
                                </tr>
                            </c:forEach>
                        </tbody>
                    </table>
                </c:when>
                <c:otherwise>
                    <div class="empty-msg">暂无待回访任务</div>
                </c:otherwise>
            </c:choose>
        </div>
    </div>
    
    <script>
        function completeFollowUp(id) {
            var healthStatus = prompt('动物健康状况（GOOD/NORMAL/POOR）：', 'GOOD');
            if (!healthStatus) return;
            
            var feedingStatus = prompt('饲养情况（EXCELLENT/GOOD/NORMAL/POOR）：', 'GOOD');
            if (!feedingStatus) return;
            
            var note = prompt('回访备注：');
            
            fetch('/admin/followup/complete', {
                method: 'POST',
                headers: {'Content-Type': 'application/json'},
                body: JSON.stringify({
                    id: id,
                    healthStatus: healthStatus,
                    feedingStatus: feedingStatus,
                    followUpNote: note
                })
            }).then(r => r.json()).then(data => {
                alert(data.msg);
                if (data.code === 200) location.reload();
            });
        }
    </script>
</body>
</html>
