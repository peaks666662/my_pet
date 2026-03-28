<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<div class="layui-side layui-bg-blue">
    <div class="layui-side-scroll">
        <ul class="layui-nav layui-nav-tree" lay-filter="test">
            <!-- 管理员/超级管理员可见 -->
            <c:if test="${session.user.userRole == 'admin' || session.user.userRole == 'super_admin'}">
                <li class="layui-nav-item layui-nav-itemed">
                    <a href="javascript:;">动物管理</a>
                    <dl class="layui-nav-child">
                        <dd><a href="/admin/animal/list">动物列表</a></dd>
                        <dd><a href="/admin/animal/add">新增动物</a></dd>
                    </dl>
                </li>
                <li class="layui-nav-item">
                    <a href="javascript:;">领养管理</a>
                    <dl class="layui-nav-child">
                        <dd><a href="/admin/adopt/audit">领养申请审核</a></dd>
                        <dd><a href="/admin/adopt/followUp">领养回访管理</a></dd>
                    </dl>
                </li>
                <li class="layui-nav-item">
                    <a href="javascript:;">医疗管理</a>
                    <dl class="layui-nav-child">
                        <dd><a href="/admin/medical/list">医疗记录列表</a></dd>
                        <dd><a href="/admin/medical/needFollowUp">待复查提醒</a></dd>
                    </dl>
                </li>
                <li class="layui-nav-item">
                    <a href="javascript:;">日志管理</a>
                    <dl class="layui-nav-child">
                        <dd><a href="/admin/log/status">状态变更日志</a></dd>
                        <dd><a href="/admin/log/operation">操作日志</a></dd>
                    </dl>
                </li>
            </c:if>
            <!-- 志愿者可见 -->
            <c:if test="${session.user.userRole == 'volunteer'}">
                <li class="layui-nav-item">
                    <a href="/volunteer/medical/add">添加医疗记录</a>
                </li>
                <li class="layui-nav-item">
                    <a href="/volunteer/rescue/add">添加救助记录</a>
                </li>
            </c:if>
            <!-- 所有角色可见 -->
            <li class="layui-nav-item">
                <a href="/common/animal/list">动物列表（前台）</a>
            </li>
        </ul>
    </div>
</div>