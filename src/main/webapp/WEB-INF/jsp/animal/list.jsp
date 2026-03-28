<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<html>
<head>
    <title>校园流浪动物救助平台 - 动物列表</title>
    <style>
        /* 全局样式重置+基础配置 */
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: "Microsoft YaHei", "PingFang SC", sans-serif;
        }
        body {
            background-color: #f5faf9; /* 浅天青背景，和修改页统一 */
            padding: 30px;
            color: #333;
        }

        /* 头部样式优化 */
        .header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 25px;
            padding-bottom: 15px;
            border-bottom: 2px solid #e8f8f5; /* 浅天青分隔线 */
            background-color: #fff;
            padding: 15px 20px;
            border-radius: 10px;
            box-shadow: 0 2px 8px rgba(72, 201, 176, 0.08);
        }
        .header h2 {
            color: #2c7a6d; /* 深天青色标题 */
            font-weight: 600;
        }

        /* 按钮样式统一（天青色为主调） */
        .btn {
            padding: 9px 18px;
            border: none;
            border-radius: 8px; /* 圆角更柔和 */
            color: white;
            cursor: pointer;
            font-size: 14px;
            margin-right: 8px;
            transition: all 0.3s ease; /* 过渡动画更丝滑 */
            box-shadow: 0 2px 4px rgba(0,0,0,0.05);
            text-decoration: none; /* 去掉超链接下划线 */
        }
        .btn-add {
            background-color: #48C9B0; /* 天青色-新增按钮 */
        }
        .btn-add:hover {
            background-color: #2c7a6d; /* 深天青hover */
            transform: translateY(-1px);
            box-shadow: 0 4px 8px rgba(72, 201, 176, 0.15);
        }
        .btn-search {
            background-color: #3498db;
        }
        .btn-search:hover {
            background-color: #2980b9;
            transform: translateY(-1px);
        }
        .btn-reset {
            background-color: #95a5a6;
        }
        .btn-reset:hover {
            background-color: #7f8c8d;
            transform: translateY(-1px);
        }
        .btn-detail {
            background-color: #1abc9c;
        }
        .btn-detail:hover {
            background-color: #16a085;
            transform: translateY(-1px);
        }
        .btn-adopt {
            background-color: #f39c12;
            color: #fff; /* 改为白色更协调 */
        }
        .btn-adopt:hover {
            background-color: #e67e22;
            transform: translateY(-1px);
        }
        .btn-edit { /* 新增修改按钮专属样式-天青色 */
            background-color: #48C9B0;
        }
        .btn-edit:hover {
            background-color: #2c7a6d;
            transform: translateY(-1px);
            box-shadow: 0 4px 8px rgba(72, 201, 176, 0.15);
        }
        .btn-delete {
            background-color: #e74c3c;
        }
        .btn-delete:hover {
            background-color: #c0392b;
            transform: translateY(-1px);
        }
        .btn-danger { /* 退出登录按钮 */
            background-color: #95a5a6;
        }
        .btn-danger:hover {
            background-color: #7f8c8d;
            transform: translateY(-1px);
        }

        /* 搜索栏优化 */
        .search-bar {
            display: flex;
            align-items: center;
            gap: 12px;
            margin-bottom: 25px;
            background-color: #fff;
            padding: 15px 20px;
            border-radius: 10px;
            box-shadow: 0 2px 8px rgba(72, 201, 176, 0.08);
        }
        .search-bar input, .search-bar select {
            padding: 10px 12px;
            border: 1px solid #e8f8f5; /* 浅天青边框 */
            border-radius: 8px;
            width: 220px;
            font-size: 14px;
            transition: border-color 0.3s;
        }
        .search-bar input:focus, .search-bar select:focus {
            border-color: #48C9B0; /* 聚焦天青色边框 */
            outline: none;
            box-shadow: 0 0 0 2px rgba(72, 201, 176, 0.15);
        }

        /* 表格样式大幅优化 */
        .table {
            width: 100%;
            border-collapse: collapse;
            background-color: #fff;
            border-radius: 10px;
            overflow: hidden; /* 配合圆角 */
            box-shadow: 0 4px 12px rgba(72, 201, 176, 0.08);
        }
        .table th {
            background-color: #e8f8f5; /* 浅天青表头背景 */
            color: #2c7a6d; /* 深天青表头文字 */
            font-weight: 600;
            padding: 15px 12px;
            text-align: center;
            border: none; /* 去掉生硬边框 */
        }
        .table td {
            padding: 15px 12px;
            text-align: center;
            border: none; /* 去掉生硬边框 */
            border-bottom: 1px solid #e8f8f5; /* 柔和分隔线 */
            vertical-align: middle; /* 所有内容垂直居中 */
        }
        .table tr:last-child td {
            border-bottom: none; /* 最后一行去掉分隔线 */
        }
        .table tr:hover {
            background-color: #f8fffe; /* 行hover浅背景 */
        }
        .table img {
            width: 80px;
            height: 80px;
            object-fit: cover;
            border-radius: 8px; /* 图片圆角 */
            border: 2px solid #e8f8f5;
        }
        .table span { /* 无照片提示 */
            color: #999;
            font-size: 13px;
        }

        /* 操作栏优化 */
        .oper-group {
            display: flex;
            gap: 8px;
            justify-content: center;
            flex-wrap: wrap; /* 适配小屏幕 */
        }
        .oper-group .btn {
            margin-right: 0; /* 去掉默认margin，用gap控制 */
            padding: 7px 12px; /* 操作按钮稍小更协调 */
        }

        /* 空数据提示优化 */
        .empty-tip {
            color: #999;
            font-size: 15px;
            padding: 40px 0;
            text-align: center;
        }
        .btn {
            padding: 6px 12px;
            border: none;
            border-radius: 4px;
            cursor: pointer;
            text-decoration: none;
        }
        .btn-primary {
            background-color: #409eff;
            color: #fff;
        }
        .btn-primary:hover {
            background-color: #3a8ee6;
        }
    </style>
</head>
<body>
<!-- 头部：新增按钮 + 退出登录 -->
        <div class="header">
            <h1>流浪动物管理列表</h1>
            <!-- 新增：功能入口按钮（根据角色显示） -->
            <div class="btn-group">
                <!-- 普通用户/学生：显示“我的领养申请” -->
                <!-- 新增：我的领养申请按钮（普通用户可见） -->
                <c:if test="${loginRoleName == '普通用户' || loginRoleName == '学生'}">
                    <a href="/apply/list" style="margin:0 10px; padding:6px 12px; background:#409eff; color:#fff; border-radius:4px; text-decoration:none;">我的领养申请</a>
                </c:if>

                <!-- 管理员/超级管理员：显示“进入管理员后台” -->
                <c:if test="${loginRoleName == '超级管理员' || loginRoleName == '管理员'}">
                    <a href="/admin/index" class="btn btn-primary" style="margin-left:10px; background-color:#409eff; color:#fff; padding:6px 12px; border-radius:4px; text-decoration:none;">
                        进入管理员后台
                    </a>
                </c:if>
                <!-- 志愿者：显示“添加医疗记录” -->
                <c:if test="${loginRoleName == '志愿者'}">
                    <a href="/medical/all" class="btn btn-primary">医疗记录</a>
                </c:if>
            </div>
            <!-- 右上角区域：显示用户名+角色 + 保留原有按钮 -->
            <div class="header-right">
                <%-- 登录用户信息：样式强化，更醒目 --%>
                <span class="user-info">
            ${loginUsername}（${loginRoleName}）
        </span>
                <%-- 新增流浪动物按钮（高饱和绿色，解决看不见问题） --%>
                    <c:if test="${loginRoleName == '超级管理员' || loginRoleName == '管理员'}">
                <a href="/animal/add" class="btn btn-search">+新增流浪动物</a>
                    </c:if>
                <%-- 退出登录按钮（高饱和蓝色，解决看不见问题） --%>
                <a href="/animal/logout" onclick="return confirm('确定要退出登录吗？')" class="btn btn-edit">退出登录</a>
            </div>
        </div>

<!-- 搜索筛选栏（带条件回显） -->
<div class="search-bar">
    <input type="text" id="keyword" name="keyword"
           value="${keyword == null ? '' : keyword}"
           placeholder="请输入昵称/类型搜索">

    <select id="type" name="type">
        <option value="">所有动物类型</option>
        <option value="猫" <c:if test="${type == '猫'}">selected</c:if>>猫</option>
        <option value="狗" <c:if test="${type == '狗'}">selected</c:if>>狗</option>
        <option value="其他" <c:if test="${type == '其他'}">selected</c:if>>其他</option>
    </select>

    <select id="status" name="status">
        <option value="">所有领养状态</option>
        <option value="可领养" <c:if test="${status == '可领养'}">selected</c:if>>可领养</option>
        <option value="已领养" <c:if test="${status == '已领养'}">selected</c:if>>已领养</option>
    </select>

    <button class="btn btn-search" onclick="search()">搜索</button>
    <button class="btn btn-reset" onclick="resetSearch()">重置</button>
</div>

<!-- 动物列表表格 -->
<table class="table">
    <thead>
    <tr>
        <th>动物照片</th>
        <th>昵称</th>
        <th>类型</th>
        <th>年龄</th>
        <th>绝育状态</th>
        <th>健康状态</th>
        <th>领养状态</th>
        <th>操作</th>
    </tr>
    </thead>
    <tbody>
    <c:choose>
        <c:when test="${not empty animalList}">
            <c:forEach items="${animalList}" var="animal">
                <tr>
                    <td>
                        <c:choose>
                            <c:when test="${not empty animal.photoPath}">
                                <img src="${animal.photoPath}" alt="${animal.animalName}" />
                            </c:when>
                            <c:otherwise>
                                <span>无照片</span>
                            </c:otherwise>
                        </c:choose>
                    </td>
                    <td>${animal.animalName}</td>
                    <td>${animal.animalType}</td>
                    <td>${animal.age}</td>
                    <td>${animal.sterilizationStatus}</td>
                    <td>${animal.healthStatus}</td>
                    <td>${animal.adoptStatus}</td>
                    <td class="oper-group">
                        <button class="btn btn-detail" onclick="toDetail(${animal.id})">详情</button>
                        <c:if test="${(loginRoleName == '普通用户' || loginRoleName == '学生') && animal.adoptStatus == '待领养'}">
                            <a href="/apply/toApplyAdopt?animalId=${animal.id}"
                               style="margin-left:8px; padding:4px 8px; background:#ff9800; color:#fff; border-radius:4px; text-decoration:none;">
                                收养
                            </a>
                        </c:if>
                        <!-- 新增：添加医疗记录按钮（仅志愿者可见） -->
                        <c:if test="${loginRoleName == '志愿者'}">
                            <a href="/medical/add?animalId=${animal.id}"
                               style="margin-left:8px; padding:4px 8px; background:#2f4050; color:#fff; border-radius:4px; text-decoration:none;">
                                添加医疗记录
                            </a>
                        </c:if>
                        <!-- 修改按钮：替换为专属天青色样式 -->
                        <c:if test="${loginRoleName == '超级管理员' || loginRoleName == '管理员'}">
                        <button class="btn btn-edit" onclick="window.location.href='${pageContext.request.contextPath}/animal/toEdit?id=${animal.id}'">修改</button>
                        </c:if>
                        <c:if test="${loginRoleName == '超级管理员' || loginRoleName == '管理员'}">
                        <button class="btn btn-delete" onclick="deleteAnimal(${animal.id})">删除</button>
                        </c:if>
                    </td>
                </tr>
            </c:forEach>
        </c:when>
        <c:otherwise>
            <tr>
                <td colspan="8" class="empty-tip">暂无动物数据</td>
            </tr>
        </c:otherwise>
    </c:choose>
    </tbody>
</table>

<script>
    // 搜索功能：携带筛选条件跳转
    function search() {
        const keyword = document.getElementById("keyword").value.trim();
        const type = document.getElementById("type").value;
        const status = document.getElementById("status").value;

        let url = "${pageContext.request.contextPath}/animal/list?";
        if (keyword) url += "keyword=" + encodeURIComponent(keyword) + "&";
        if (type) url += "type=" + type + "&";
        if (status) url += "status=" + status;

        // 移除最后多余的&
        url = url.replace(/&$/, "");
        location.href = url;
    }

    // 重置筛选条件
    function resetSearch() {
        location.href = "${pageContext.request.contextPath}/animal/list";
    }

    // 跳转到详情页
    function toDetail(id) {
        location.href = "${pageContext.request.contextPath}/animal/detail/" + id;
    }

    // 领养操作
    function adoptAnimal(id) {
        if (confirm("确认领养这只动物吗？领养后状态将改为「已领养」")) {
            location.href = "${pageContext.request.contextPath}/animal/adopt/" + id;
        }
    }

    // 删除操作
    function deleteAnimal(id) {
        if (confirm("确认删除该动物信息吗？此操作不可恢复！")) {
            location.href = "${pageContext.request.contextPath}/animal/delete/" + id;
        }
    }

    // 回车触发搜索
    document.getElementById("keyword").addEventListener("keydown", function(e) {
        if (e.key === "Enter") search();
    });
</script>
</body>
</html>