<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<html>
<head>
    <title>管理员后台 - 动物救助平台</title>
    <style>
        /* 全局重置+基础样式 */
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: "微软雅黑", sans-serif;
        }
        body {
            background-color: #f5f7fa;
            color: #333;
        }

        /* 整体容器：侧边栏+主内容 */
        .admin-container {
            display: flex;
            min-height: 100vh;
        }

        /* 侧边栏样式 */
        .sidebar {
            width: 220px;
            background-color: #2f4050;
            color: #fff;
            padding: 20px 0;
        }
        .sidebar h2 {
            text-align: center;
            font-size: 18px;
            margin-bottom: 30px;
            padding-bottom: 10px;
            border-bottom: 1px solid #4e5b6a;
        }
        .sidebar ul {
            list-style: none;
        }
        .sidebar ul li {
            margin: 5px 0;
        }
        .sidebar ul li a {
            display: block;
            padding: 12px 20px;
            color: #a7b1c2;
            text-decoration: none;
            font-size: 14px;
            transition: all 0.3s;
        }
        .sidebar ul li a:hover, .sidebar ul li a.active {
            background-color: #1f2d3d;
            color: #fff;
            border-left: 3px solid #1ab394;
        }

        /* 主内容区样式 */
        .main-content {
            flex: 1;
            padding: 20px;
        }
        .main-content h1 {
            font-size: 22px;
            margin-bottom: 20px;
            color: #2f4050;
            font-weight: 600;
        }

        /* 统计卡片网格 */
        .stats-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(240px, 1fr));
            gap: 20px;
            margin-bottom: 30px;
        }
        .stat-card {
            background-color: #fff;
            padding: 20px;
            border-radius: 6px;
            box-shadow: 0 2px 12px rgba(0,0,0,0.08);
            transition: all 0.3s;
        }
        .stat-card:hover {
            box-shadow: 0 4px 16px rgba(0,0,0,0.12);
        }
        .stat-card h3 {
            font-size: 14px;
            color: #888;
            margin-bottom: 10px;
        }
        .stat-value {
            font-size: 28px;
            font-weight: 600;
            color: #2f4050;
            margin-bottom: 15px;
        }
        .stat-card a {
            font-size: 13px;
            color: #1ab394;
            text-decoration: none;
        }
        .stat-card a:hover {
            text-decoration: underline;
        }
    </style>
</head>
<body>
<div class="admin-container">
    <!-- 侧边栏导航 -->
    <div class="sidebar">
        <h2>管理中心</h2>
        <ul>
            <li><a href="/admin/index" class="active">控制台</a></li>
            <li><a href="/admin/apply/list">领养申请管理</a></li>
            <li><a href="/admin/followup/pending">回访管理</a></li>
            <li><a href="/admin/agreement/list">领养协议管理</a></li>
            <li><a href="/admin/log/list">系统日志</a></li>
            <li>
                <a href="/user/logout" onclick="return confirm('确定要退出登录吗？')" style="color:#f56c6c;">退出登录</a>
            </li>
        </ul>
    </div>

    <!-- 主内容区 -->
    <div class="main-content">
        <h1>控制台</h1>

        <!-- 统计卡片区域 -->
        <div class="stats-grid">
            <div class="stat-card">
                <h3>待审核申请</h3>
                <p class="stat-value">${pendingApplyCount}</p>
                <a href="/admin/apply/list">查看详情</a>
            </div>

            <div class="stat-card">
                <h3>待回访记录</h3>
                <p class="stat-value">${pendingFollowUpCount}</p>
                <a href="/admin/followup/pending">查看详情</a>
            </div>

            <div class="stat-card">
                <h3>总动物数</h3>
                <p class="stat-value">${totalAnimalCount}</p>
                <a href="/animal/list">查看详情</a>
            </div>
        </div>
    </div>
</div>
</body>
</html>