<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<html>
<head>
    <title>医疗记录 - ${animal.animalName}</title>
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <style>
        /* 全局样式重置 */
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: "Microsoft YaHei", Arial, sans-serif;
        }

        body {
            background-color: #f5f7fa;
            color: #333;
            line-height: 1.6;
            padding: 20px 0;
        }

        /* 容器样式 */
        .container {
            max-width: 1200px;
            margin: 0 auto;
            padding: 0 20px;
        }

        /* 标题样式 */
        h1 {
            color: #2c3e50;
            margin-bottom: 24px;
            font-size: 24px;
            font-weight: 600;
            border-left: 4px solid #3498db;
            padding-left: 12px;
        }

        /* 按钮通用样式 */
        .btn {
            display: inline-block;
            padding: 8px 16px;
            background-color: #3498db;
            color: white;
            text-decoration: none;
            border-radius: 4px;
            border: none;
            cursor: pointer;
            font-size: 14px;
            transition: all 0.3s ease;
            margin-right: 10px;
            margin-bottom: 20px;
        }

        /* 次要按钮 */
        .btn-secondary {
            background-color: #95a5a6;
        }

        /* 小按钮 */
        .btn-small {
            padding: 4px 10px;
            font-size: 12px;
            margin-right: 5px;
            margin-bottom: 0;
        }

        /* 危险按钮（删除） */
        .btn-danger {
            background-color: #e74c3c;
        }

        /* 按钮hover效果 */
        .btn:hover {
            opacity: 0.9;
            transform: translateY(-1px);
            box-shadow: 0 2px 5px rgba(0,0,0,0.1);
        }

        .btn:active {
            transform: translateY(0);
        }

        /* 表格样式 */
        .data-table {
            width: 100%;
            border-collapse: collapse;
            background-color: white;
            border-radius: 8px;
            overflow: hidden;
            box-shadow: 0 2px 10px rgba(0,0,0,0.05);
            margin-bottom: 20px;
        }

        /* 表头样式 */
        .data-table thead {
            background-color: #2c3e50;
            color: white;
        }

        .data-table th {
            padding: 14px 12px;
            text-align: left;
            font-weight: 500;
            font-size: 14px;
        }

        /* 表体样式 */
        .data-table td {
            padding: 12px 12px;
            border-bottom: 1px solid #ecf0f1;
            font-size: 14px;
            color: #555;
        }

        /* 隔行变色 */
        .data-table tbody tr:nth-child(even) {
            background-color: #f8f9fa;
        }

        /* 行hover效果 */
        .data-table tbody tr:hover {
            background-color: #eef2f7;
            transition: background-color 0.2s ease;
        }

        /* 响应式处理（小屏幕表格滚动） */
        @media (max-width: 768px) {
            .table-wrapper {
                overflow-x: auto;
            }
            .data-table {
                min-width: 600px;
            }
            h1 {
                font-size: 20px;
            }
            .btn {
                padding: 6px 12px;
                font-size: 13px;
            }
        }
    </style>
</head>
<body>
<div class="container">
    <h1>${animal.animalName}的医疗记录</h1>

    <!-- 按钮组 -->
    <div class="btn-group">
        <a href="/animal/detail/${animalId}" class="btn btn-secondary">返回动物详情</a>
        <c:if test="${loginRoleName == '志愿者' || loginRoleName == '管理员'}">
            <a href="/medical/toAdd?animalId=${animalId}" class="btn">添加医疗记录</a>
        </c:if>
    </div>

    <!-- 表格容器（适配小屏幕滚动） -->
    <div class="table-wrapper">
        <table class="data-table">
            <thead>
            <tr>
                <th>日期</th>
                <th>就诊原因</th>
                <th>诊断结果</th>
                <th>处理方式</th>
                <th>操作人ID</th>
                <th>操作</th>
            </tr>
            </thead>
            <tbody>
            <c:forEach items="${records}" var="record">
                <tr>
                    <td>${record.recordDate}</td>
                    <td>${record.recordTitle}</td>
                    <td>${record.diagnosis}</td>
                    <td>${record.treatment}</td>
                    <td>${record.operatorId}</td>
                    <td>
                        <a href="/medical/edit/${record.id}" class="btn btn-small">编辑</a>
                        <a href="javascript:deleteRecord(${record.id})" class="btn btn-small btn-danger">删除</a>

                    </td>
                </tr>
            </c:forEach>
            </tbody>
        </table>
    </div>
</div>

<script>
    function deleteRecord(id) {
        if (confirm("确定要删除这条记录吗？删除后无法恢复！")) {
            fetch('/medical/delete/' + id, {
                method: 'POST',
                headers: {
                    'Content-Type': 'application/json'
                }
            })
                .then(response => response.json())
                .then(data => {
                    if (data.success) {
                        alert("删除成功");
                        location.reload();
                    } else {
                        // 兜底：如果没有msg，显示“未知错误”
                        alert("删除失败：" + (data.msg || "未知错误"));
                    }
                })
                .catch(error => {
                    alert("删除请求异常：" + error.message);
                });
        }
    }
</script>
</body>
</html>