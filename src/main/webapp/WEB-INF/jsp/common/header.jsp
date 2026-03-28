<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<div class="layui-header layui-bg-blue">
    <div class="layui-logo">校园流浪动物管理系统</div>
    <!-- 右侧用户信息/通知/退出 -->
    <ul class="layui-nav layui-nav-right">
        <li class="layui-nav-item layui-badge-dot layui-badge-green">
            <a href="javascript:;">
                <i class="layui-icon layui-icon-notice"></i> 待审核申请数
                <span class="layui-badge layui-bg-green">${pendingApplyCount}</span>
            </a>
        </li>
        <li class="layui-nav-item layui-badge-dot layui-badge-red">
            <a href="javascript:;">
                <i class="layui-icon layui-icon-clock"></i> 待复查记录数
                <span class="layui-badge layui-bg-red">${pendingMedicalCount}</span>
            </a>
        </li>
        <li class="layui-nav-item">
            <a href="javascript:;">${session.user.username}（${session.user.userRole}）</a>
            <dl class="layui-nav-child">
                <dd><a href="/user/center">个人中心</a></dd>
                <dd><a href="/user/logout">退出登录</a></dd>
            </dl>
        </li>
    </ul>
</div>