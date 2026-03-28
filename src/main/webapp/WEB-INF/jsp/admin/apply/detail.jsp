<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>领养申请详情 - 管理后台</title>
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }
        body { font-family: 'Microsoft YaHei', sans-serif; background: #f5f5f5; padding: 20px; }
        .container { max-width: 900px; margin: 0 auto; }
        .back-link { color: #3498db; text-decoration: none; margin-bottom: 20px; display: inline-block; }
        .card { background: white; border-radius: 10px; padding: 25px; margin-bottom: 20px; box-shadow: 0 2px 10px rgba(0,0,0,0.1); }
        .card h2 { color: #333; margin-bottom: 20px; border-bottom: 2px solid #3498db; padding-bottom: 10px; }
        .info-grid { display: grid; grid-template-columns: repeat(2, 1fr); gap: 15px; }
        .info-item { padding: 10px; background: #f8f9fa; border-radius: 5px; }
        .info-item label { color: #666; font-size: 12px; display: block; margin-bottom: 5px; }
        .info-item span { color: #333; font-weight: 500; }
        .commitment { padding: 15px; background: #fff3cd; border-radius: 5px; margin-top: 15px; }
        .commitment h4 { color: #856404; margin-bottom: 10px; }
        .reason { padding: 15px; background: #e8f4fd; border-radius: 5px; margin-top: 15px; }
        .reason h4 { color: #0c5460; margin-bottom: 10px; }
        .animal-info { display: flex; align-items: center; gap: 20px; }
        .animal-photo { width: 150px; height: 150px; object-fit: cover; border-radius: 10px; }
        .status-badge { display: inline-block; padding: 5px 15px; border-radius: 20px; font-weight: bold; }
        .status-pending { background: #fff3cd; color: #856404; }
        .status-approved { background: #d4edda; color: #155724; }
        .status-rejected { background: #f8d7da; color: #721c24; }
        .btn-group { margin-top: 20px; text-align: center; }
        .btn { padding: 10px 25px; border: none; border-radius: 5px; cursor: pointer; margin: 0 10px; font-size: 16px; }
        .btn-approve { background: #27ae60; color: white; }
        .btn-reject { background: #e74c3c; color: white; }
        .btn-back { background: #95a5a6; color: white; text-decoration: none; display: inline-block; }
    </style>
</head>
<body>
    <div class="container">
        <a href="/admin/apply/list" class="back-link">← 返回申请列表</a>
        
        <div class="card">
            <h2>申请信息</h2>
            <div class="info-grid">
                <div class="info-item">
                    <label>申请编号</label>
                    <span>#${apply.id}</span>
                </div>
                <div class="info-item">
                    <label>申请状态</label>
                    <c:choose>
                        <c:when test="${apply.applyStatus == 'PENDING'}">
                            <span class="status-badge status-pending">待审核</span>
                        </c:when>
                        <c:when test="${apply.applyStatus == 'APPROVED'}">
                            <span class="status-badge status-approved">已通过</span>
                        </c:when>
                        <c:when test="${apply.applyStatus == 'REJECTED'}">
                            <span class="status-badge status-rejected">已拒绝</span>
                        </c:when>
                    </c:choose>
                </div>
                <div class="info-item">
                    <label>申请人姓名</label>
                    <span>${apply.applicantName}</span>
                </div>
                <div class="info-item">
                    <label>学号</label>
                    <span>${apply.studentId}</span>
                </div>
                <div class="info-item">
                    <label>联系电话</label>
                    <span>${apply.contactPhone}</span>
                </div>
                <div class="info-item">
                    <label>微信号</label>
                    <span>${apply.contactWechat}</span>
                </div>
                <div class="info-item" style="grid-column: span 2;">
                    <label>居住地址</label>
                    <span>${apply.address}</span>
                </div>
                <div class="info-item">
                    <label>申请时间</label>
                    <span><fmt:formatDate value="${apply.applyTime}" pattern="yyyy-MM-dd HH:mm:ss"/></span>
                </div>
                <div class="info-item">
                    <label>审核时间</label>
                    <span><fmt:formatDate value="${apply.reviewTime}" pattern="yyyy-MM-dd HH:mm:ss"/></span>
                </div>
            </div>
            
            <div class="commitment">
                <h4>领养承诺</h4>
                <p>${apply.adoptCommitment}</p>
            </div>
            
            <div class="reason">
                <h4>领养理由</h4>
                <p>${apply.applyReason}</p>
            </div>
            
            <c:if test="${apply.reviewOpinion != null && apply.reviewOpinion != ''}">
                <div class="reason" style="background: #f8f9fa;">
                    <h4>审核意见</h4>
                    <p>${apply.reviewOpinion}</p>
                </div>
            </c:if>
        </div>
        
        <div class="card">
            <h2>申请领养的动物</h2>
            <c:if test="${apply.animal != null}">
                <div class="animal-info">
                    <img src="${apply.animal.photoPath}" alt="${apply.animal.animalName}" class="animal-photo" 
                         onerror="this.src='/images/default-animal.png'">
                    <div class="info-grid" style="flex: 1;">
                        <div class="info-item">
                            <label>动物名称</label>
                            <span>${apply.animal.animalName}</span>
                        </div>
                        <div class="info-item">
                            <label>类型</label>
                            <span>${apply.animal.animalType}</span>
                        </div>
                        <div class="info-item">
                            <label>品种</label>
                            <span>${apply.animal.breed}</span>
                        </div>
                        <div class="info-item">
                            <label>当前状态</label>
                            <span>${apply.animal.adoptStatus}</span>
                        </div>
                    </div>
                </div>
            </c:if>
        </div>
        
        <c:if test="${apply.applyStatus == 'PENDING'}">
            <div class="btn-group">
                <a href="/admin/apply/list" class="btn btn-back">返回</a>
                <button class="btn btn-reject" onclick="rejectApply()">拒绝</button>
                <button class="btn btn-approve" onclick="approveApply()">通过</button>
            </div>
        </c:if>
    </div>
    
    <script>
        function approveApply() {
            var opinion = prompt('请输入审核意见（可选）：');
            if (opinion === null) return;
            
            fetch('/admin/apply/approve', {
                method: 'POST',
                headers: {'Content-Type': 'application/x-www-form-urlencoded'},
                body: 'id=${apply.id}&reviewOpinion=' + encodeURIComponent(opinion)
            }).then(r => r.json()).then(data => {
                alert(data.msg);
                if (data.code === 200) location.reload();
            });
        }
        
        function rejectApply() {
            var opinion = prompt('请输入拒绝原因：');
            if (!opinion) {
                alert('请输入拒绝原因');
                return;
            }
            
            fetch('/admin/apply/reject', {
                method: 'POST',
                headers: {'Content-Type': 'application/x-www-form-urlencoded'},
                body: 'id=${apply.id}&reviewOpinion=' + encodeURIComponent(opinion)
            }).then(r => r.json()).then(data => {
                alert(data.msg);
                if (data.code === 200) location.reload();
            });
        }
    </script>
</body>
</html>
