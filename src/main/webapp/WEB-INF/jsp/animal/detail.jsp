<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<html>
<head>
    <title>${animal.animalName} - 动物详情</title>
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }
        body { font-family: "Microsoft YaHei", sans-serif; padding: 20px; }
        .detail-container { max-width: 800px; margin: 0 auto; }
        .detail-header { margin-bottom: 20px; padding-bottom: 10px; border-bottom: 1px solid #eee; display: flex; justify-content: space-between; align-items: center; }
        .btn-back {
            padding: 8px 16px; background-color: #007bff; color: white;
            border: none; border-radius: 4px; cursor: pointer;
        }
        .detail-card { display: flex; gap: 20px; margin-bottom: 20px; }
        .detail-photo { width: 200px; height: 200px; border-radius: 8px; overflow: hidden; }
        .detail-photo img { width: 100%; height: 100%; object-fit: cover; }
        .detail-info { flex: 1; }
        .info-item { margin-bottom: 10px; font-size: 16px; }
        .info-item label { display: inline-block; width: 100px; font-weight: 500; color: #666; }
        .detail-desc { margin-top: 20px; padding: 10px; background-color: #f8f9fa; border-radius: 4px; }
        .detail-desc label { display: block; margin-bottom: 5px; font-weight: 500; }
        .detail-desc-content { line-height: 1.6; color: #333; }
    </style>
</head>
<body>
<div class="detail-container">
    <div class="detail-header">
        <h2>${animal.animalName} - 详情信息</h2>
        <button class="btn-back" onclick="location.href='${pageContext.request.contextPath}/animal/list'">返回列表</button>
    </div>

    <div class="detail-card">
        <div class="detail-photo">
            <c:choose>
                <c:when test="${not empty animal.photoPath}">
                    <img src="${animal.photoPath}" alt="${animal.animalName}的照片" class="img-thumbnail">
                </c:when>
                <c:otherwise>
                    <p class="text-muted">暂无照片</p>
                </c:otherwise>
            </c:choose>
        </div>

        <div class="detail-info">
            <div class="info-item">
                <label>动物类型：</label>
                <span>${animal.animalType}</span>
            </div>
            <div class="info-item">
                <label>年龄：</label>
                <span>${animal.age}</span>
            </div>
            <div class="info-item">
                <label>绝育状态：</label>
                <span>${animal.sterilizationStatus}</span>
            </div>
            <div class="info-item">
                <label>健康状态：</label>
                <span>${animal.healthStatus}</span>
            </div>
            <div class="info-item">
                <label>领养状态：</label>
                <span style="color: ${animal.adoptStatus == '可领养' ? 'green' : 'red'}">${animal.adoptStatus}</span>
            </div>
            <div class="info-item">
                <label>创建时间：</label>
                <span>${animal.createTime}</span>
            </div>
            <div class="info-item">
                <label>更新时间：</label>
                <span>${animal.updateTime}</span>
            </div>
        </div>
    </div>

    <div class="detail-desc">
        <label>备注说明：</label>
        <div class="detail-desc-content">
            <c:choose>
                <c:when test="${not empty animal.description}">
                    ${animal.description}
                </c:when>
                <c:otherwise>
                    暂无备注信息
                </c:otherwise>
            </c:choose>
        </div>
    </div>
</div>
</body>
</html>