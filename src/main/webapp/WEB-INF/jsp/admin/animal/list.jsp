<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="utf-8">
    <title>动物管理列表</title>
    <link rel="stylesheet" href="/static/css/layui.css">
    <link rel="stylesheet" href="/static/css/custom.css">
</head>
<body class="layui-layout-body">
<div class="layui-layout layui-layout-admin">
    <!-- 头部/侧边栏复用 -->
    <jsp:include page="/src/main/webapp/WEB-INF/jsp/common/header.jsp"></jsp:include>
    <jsp:include page="/src/main/webapp/WEB-INF/jsp/common/sidebar.jsp"></jsp:include>

    <!-- 主内容 -->
    <div class="layui-body" style="padding: 15px;">
        <div class="layui-card">
            <div class="layui-card-header">
                流浪动物管理列表
                <div class="layui-btn-group layui-card-header-right">
                    <a href="/admin/animal/add" class="layui-btn layui-btn-blue">+新增流浪动物</a>
                    <a href="/user/logout" class="layui-btn layui-btn-green">退出登录</a>
                </div>
            </div>
            <div class="layui-card-body">
                <!-- 筛选栏 -->
                <form class="layui-form layui-form-inline" lay-filter="animalSearch">
                    <div class="layui-form-item">
                        <input type="text" name="keyword" placeholder="请输入昵称/类型搜索" class="layui-input">
                    </div>
                    <div class="layui-form-item">
                        <select name="animalType" class="layui-select">
                            <option value="">所有动物类型</option>
                            <option value="猫">猫</option>
                            <option value="狗">狗</option>
                            <option value="其他">其他</option>
                        </select>
                    </div>
                    <div class="layui-form-item">
                        <select name="adoptStatus" class="layui-select">
                            <option value="">所有领养状态</option>
                            <option value="待领养">待领养</option>
                            <option value="已领养">已领养</option>
                            <option value="暂养">暂养</option>
                        </select>
                    </div>
                    <div class="layui-form-item">
                        <button class="layui-btn layui-btn-blue" lay-submit lay-filter="search">搜索</button>
                        <button type="reset" class="layui-btn layui-btn-normal">重置</button>
                    </div>
                </form>

                <!-- 动物列表表格（保留原有查询功能，仅改样式） -->
                <table class="layui-table layui-table-hover" lay-size="sm">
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
                    <c:forEach items="${animalList}" var="animal">
                        <tr>
                            <td><img src="${animal.photoUrl}" width="50" height="50" alt="${animal.animalName}"></td>
                            <td>${animal.animalName}</td>
                            <td>${animal.breed}</td>
                            <td>${animal.age}</td>
                            <td>${animal.sterilizationStatus}</td>
                            <td>${animal.healthStatus}</td>
                            <td>${animal.adoptStatus}</td>
                            <td>
                                <a href="/admin/animal/detail?id=${animal.id}" class="layui-btn layui-btn-xs layui-btn-green">详情</a>
                                <a href="/admin/animal/edit?id=${animal.id}" class="layui-btn layui-btn-xs layui-btn-blue">修改</a>
                                <c:if test="${session.user.userRole == 'super_admin'}">
                                    <a href="/admin/animal/delete?id=${animal.id}" class="layui-btn layui-btn-xs layui-btn-red" onclick="return confirm('确定删除？')">删除</a>
                                </c:if>
                            </td>
                        </tr>
                    </c:forEach>
                    </tbody>
                </table>

                <!-- 分页（保留原有分页功能） -->
                <div class="layui-box layui-laypage layui-laypage-default">
                    <a class="layui-laypage-prev ${pageNum == 1 ? 'layui-disabled' : ''}" href="?pageNum=${pageNum-1}">上一页</a>
                    <c:forEach begin="1" end="${totalPage}" var="i">
                        <a class="layui-laypage-curr ${pageNum == i ? 'layui-laypage-em' : ''}" href="?pageNum=${i}">${i}</a>
                    </c:forEach>
                    <a class="layui-laypage-next ${pageNum == totalPage ? 'layui-disabled' : ''}" href="?pageNum=${pageNum+1}">下一页</a>
                </div>
            </div>
        </div>
    </div>

    <jsp:include page="/src/main/webapp/WEB-INF/jsp/common/footer.jsp"></jsp:include>
</div>

<script src="/static/js/layui.js"></script>
<script>
    layui.use(['form', 'table'], function(){
        var form = layui.form;
        var table = layui.table;
        // 表单提交（保留原有搜索逻辑）
        form.on('submit(search)', function(data){
            var keyword = data.field.keyword;
            var animalType = data.field.animalType;
            var adoptStatus = data.field.adoptStatus;
            location.href = "/admin/animal/list?keyword="+keyword+"&animalType="+animalType+"&adoptStatus="+adoptStatus;
            return false;
        });
    });
</script>
</body>
</html>