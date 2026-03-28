<%@ page contentType="text/html;charset=UTF-8" language="java" isELIgnored="false" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>申请领养 - ${animal.animalName}</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <script src="https://cdn.jsdelivr.net/npm/jquery@3.6.4/dist/jquery.min.js"></script>
    <script src="https://cdn.jsdelivr.net/npm/jquery-validation@1.19.5/dist/jquery.validate.min.js"></script>
    <style>
        .apply-form-container {
            background: white;
            padding: 30px;
            border-radius: 10px;
            box-shadow: 0 4px 12px rgba(0,0,0,0.05);
            margin-top: 20px;
        }
        .error {
            color: #dc3545;
            font-size: 0.875rem;
        }
    </style>
</head>
<body>
<!-- 导航栏 -->

<div class="container">
    <div class="apply-form-container">
        <h3>申请领养：${animal.animalName}</h3>
        <form id="applyForm" action="/apply/submit" method="post">
            <input type="hidden" name="animalId" value="${animal.id}">

            <div class="mb-3">
                <label for="realName" class="form-label">真实姓名</label>
                <input type="text" class="form-control" id="realName" name="realName" required>
            </div>

            <div class="mb-3">
                <label for="phone" class="form-label">联系电话</label>
                <input type="text" class="form-control" id="phone" name="phone" required>
            </div>

            <div class="mb-3">
                <label for="address" class="form-label">居住地址</label>
                <input type="text" class="form-control" id="address" name="address" required>
            </div>

            <div class="mb-3">
                <label for="applyReason" class="form-label">领养理由（至少20字）</label>
                <textarea class="form-control" id="applyReason" name="applyReason" rows="4" required></textarea>
            </div>

            <button type="submit" class="btn btn-primary">提交申请</button>
        </form>
    </div>
</div>

<script>
    // 表单验证
    $(function() {
        $("#applyForm").validate({
            rules: {
                realName: { required: true, minlength: 2 },
                phone: {
                    required: true,
                    pattern: /^1[3-9]\d{9}$/ // 手机号正则
                },
                address: { required: true },
                applyReason: { required: true, minlength: 20 }
            },
            messages: {
                realName: { required: "请输入真实姓名", minlength: "姓名至少2个字符" },
                phone: { required: "请输入手机号", pattern: "请输入正确的手机号" },
                address: { required: "请输入居住地址" },
                applyReason: { required: "请填写领养理由", minlength: "理由至少20字" }
            },
            errorPlacement: function(error, element) {
                // 错误信息放在输入框下方
                error.insertAfter(element);
            }
        });
    });
</script>
</body>
</html>