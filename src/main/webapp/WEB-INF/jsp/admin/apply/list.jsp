<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<script src="https://cdn.bootcdn.net/ajax/libs/jquery/3.6.4/jquery.min.js"></script>
<html>
<head>
    <title>我的领养申请</title>
    <style>
        /* 全局样式：页面背景+字体统一 */
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: "微软雅黑", sans-serif;
        }
        body {
            background-color: #f5f7fa;
            padding: 20px;
        }

        /* 页面容器：白色背景+阴影+圆角 */
        .page-container {
            max-width: 1200px;
            margin: 0 auto;
            background-color: #fff;
            border-radius: 8px;
            box-shadow: 0 2px 12px rgba(0,0,0,0.05);
            padding: 20px;
        }

        /* 标题样式 */
        .page-title {
            font-size: 22px;
            color: #2f4050;
            margin-bottom: 20px;
            font-weight: 600;
            border-bottom: 1px solid #f0f2f5;
            padding-bottom: 10px;
        }

        /* 返回按钮样式 */
        .back-btn {
            display: inline-block;
            padding: 6px 12px;
            background-color: #409eff;
            color: #fff;
            text-decoration: none;
            border-radius: 4px;
            margin-bottom: 15px;
            font-size: 14px;
        }
        .back-btn:hover {
            background-color: #3a8ee6;
        }

        /* 表格样式：规整排版 */
        .apply-table {
            width: 100%;
            border-collapse: collapse;
            font-size: 14px;
        }
        .apply-table th, .apply-table td {
            padding: 12px 16px;
            text-align: left;
            border-bottom: 1px solid #f0f2f5;
        }
        .apply-table th {
            background-color: #f8f9fa;
            color: #666;
            font-weight: 600;
        }
        .apply-table tr:hover {
            background-color: #f8f9fa;
        }

        /* 状态标签样式：区分不同状态 */
        .status-tag {
            padding: 2px 8px;
            border-radius: 4px;
            font-size: 12px;
            color: #fff;
        }
        .status-pending {
            background-color: #e6a23c;
        }
        .status-approved {
            background-color: #67c23a;
        }
        .status-rejected {
            background-color: #f56c6c;
        }

        /* 空数据提示 */
        .empty-tip {
            text-align: center;
            padding: 40px 0;
            color: #999;
            font-size: 14px;
        }
    </style>
</head>
<body>
<div class="page-container">
    <!-- 标题+返回按钮 -->
    <div style="display: flex; justify-content: space-between; align-items: center;">
        <h1 class="page-title">我的领养申请</h1>
        <a href="/animal/list" class="back-btn">返回动物列表</a>
    </div>

    <!-- 领养申请表格 -->
    <table class="apply-table">
        <thead>
        <tr>
            <th>序号</th>
            <th>动物名称</th>
            <th>申请时间</th>
            <th>状态</th>
            <th>操作</th>
        </tr>
        </thead>
        <tbody>
        <!-- 循环展示申请数据 -->
        <c:forEach items="${applies}" var="apply" varStatus="status">
            <tr>
                <td>${status.index + 1}</td>
                <td>${apply.animalName}</td>
                <td>${apply.applyTime}</td>
                <td>
                    <c:choose>
                        <c:when test="${apply.applyStatus == 'PENDING'}">
                            <span class="status-tag status-pending">待审核</span>
                        </c:when>
                        <c:when test="${apply.applyStatus == 'APPROVED'}">
                            <span class="status-tag status-approved">已通过</span>
                        </c:when>
                        <c:when test="${apply.applyStatus == 'REJECTED'}">
                            <span class="status-tag status-rejected">已拒绝</span>
                        </c:when>
                    </c:choose>
                </td>
                <!-- 操作列 -->
                <td>
                    <a href="/admin/apply/detail/${apply.id}" class="btn btn-small">查看详情</a>

                        <div class="approve-ops" style="margin: 20px 0;">
                            <button  id="approveBtn_${apply.id}" data-id="${apply.id}" style="background: green; color: white; padding: 8px 16px; border: none; border-radius: 4px; margin-right: 10px;">批准</button>
                            <button id="rejectBtn" data-id="${apply.id}" style="background: red; color: white; padding: 8px 16px; border: none; border-radius: 4px;">拒绝</button>
                            <!-- 拒绝理由输入框（默认隐藏） -->
                            <div id="rejectReason" style="display: none; margin-top: 10px;">
                                <input type="text" id="reasonInput" placeholder="请输入拒绝理由" style="padding: 8px; width: 300px;">
                                <button id="confirmRejectBtn" style="margin-left: 10px; padding: 8px 16px;">确认拒绝</button>
                            </div>
                        </div>
                </td>
            </tr>
        </c:forEach>

        <!-- 无数据时的提示 -->
        <c:if test="${empty applies}">
            <tr>
                <td colspan="5" class="empty-tip">暂无领养申请，快去申请领养小动物吧~</td>
            </tr>
        </c:if>
        </tbody>
    </table>
</div>
</body>



<%-- 2. 编写点击事件（事件委托，针对所有审批按钮） --%>
<script>
    $(function() {
        // ========== 批准申请 ==========
        $(document).on('click', '.approveBtn', function() {
            let applyId = $(this).data('id'); // 获取当前申请ID
            if (confirm('确定批准该领养申请吗？')) {
                // 发送POST请求到后端审批接口
                $.post('/admin/apply/approve/' + applyId, function(res) {
                    if (res.success) {
                        alert('批准成功！');
                        window.location.reload(); // 刷新页面更新状态
                    } else {
                        alert('批准失败：' + res.msg);
                    }
                }).fail(function() {
                    alert('接口请求失败，请检查后端是否实现审批接口！');
                });
            }
        });

        // ========== 显示拒绝理由输入框 ==========
        $(document).on('click', '.rejectBtn', function() {
            let applyId = $(this).data('id');
            // 隐藏其他输入框，只显示当前申请的
            $('.rejectReason').hide();
            $('.rejectReason[data-id="' + applyId + '"]').show();
        });

        // ========== 确认拒绝申请 ==========
        $(document).on('click', '.confirmRejectBtn', function() {
            let applyId = $(this).data('id');
            // 获取对应申请的拒绝理由
            let reason = $('.reasonInput', '.rejectReason[data-id="' + applyId + '"]').val();
            if (!reason) {
                alert('请输入拒绝理由！');
                return;
            }
            if (confirm('确定拒绝该领养申请吗？')) {
                // 发送POST请求，携带拒绝理由
                $.post('/admin/apply/reject/' + applyId, {reason: reason}, function(res) {
                    if (res.success) {
                        alert('拒绝成功！');
                        window.location.reload();
                    } else {
                        alert('拒绝失败：' + res.msg);
                    }
                }).fail(function() {
                    alert('接口请求失败，请检查后端是否实现拒绝接口！');
                });
            }
        });
    });
</script>
</html>