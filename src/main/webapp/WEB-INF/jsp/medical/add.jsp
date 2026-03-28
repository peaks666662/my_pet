<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>添加医疗记录 - ${animal.animalName}</title>
    <style>
        /* 样式保持不变 */
        * { margin: 0; padding: 0; box-sizing: border-box; }
        body { font-family: 'Microsoft YaHei', sans-serif; background: #f5f5f5; padding: 20px; }
        .container { max-width: 700px; margin: 0 auto; }
        .back-link { color: #3498db; text-decoration: none; margin-bottom: 20px; display: inline-block; }
        h1 { color: #333; margin-bottom: 20px; }
        .form-card { background: white; border-radius: 10px; padding: 30px; box-shadow: 0 2px 10px rgba(0,0,0,0.1); }
        .form-group { margin-bottom: 20px; }
        .form-group label { display: block; color: #333; margin-bottom: 8px; font-weight: 500; }
        .form-group input, .form-group select, .form-group textarea {
            width: 100%; padding: 10px; border: 1px solid #ddd; border-radius: 5px; font-size: 14px;
        }
        .form-group textarea { height: 100px; resize: vertical; }
        .form-row { display: grid; grid-template-columns: repeat(2, 1fr); gap: 20px; }
        .btn-submit {
            width: 100%; padding: 12px; background: #27ae60; color: white; border: none;
            border-radius: 5px; font-size: 16px; cursor: pointer;
        }
        .btn-submit:hover { background: #229954; }
        .required { color: #e74c3c; }
        .error-msg { color: #e74c3c; margin: 10px 0; }
    </style>
</head>
<body>
<div class="container">
    <a href="/medical/animal/${animalId}" class="back-link">← 返回医疗档案</a>
    <h1>添加医疗记录 - ${animal.animalName}</h1>

    <!-- 显示错误信息 -->
    <c:if test="${not empty errorMsg}">
        <div class="error-msg">${errorMsg}</div>
    </c:if>

    <div class="form-card">
        <!-- 表单提交地址修改为与Controller的addRecord方法匹配 -->
        <form action="${pageContext.request.contextPath}/medical/add"  method="post" enctype="multipart/form-data">
            <input type="hidden" name="animalId" value="${animalId}">

            <div class="form-row">
                <div class="form-group">
                    <label>记录类型 <span class="required">*</span></label>
                    <select name="recordType" required>
                        <option value="">请选择</option>
                        <option value="VACCINE">疫苗接种</option>
                        <option value="TREATMENT">看病治疗</option>
                        <option value="STERILIZATION">绝育手术</option>
                        <option value="MEDICATION">用药记录</option>
                        <option value="CHECKUP">常规检查</option>
                    </select>
                </div>
                <div class="form-group">
                    <label>记录日期 <span class="required">*</span></label>
                    <input type="date" name="recordDate" required>
                </div>
            </div>

            <div class="form-group">
                <label>记录标题 <span class="required">*</span></label>
                <input type="text" name="recordTitle" placeholder="如：狂犬疫苗第一针" required>
            </div>

            <div class="form-row">
                <div class="form-group">
                    <label>医院/诊所</label>
                    <input type="text" name="hospital" placeholder="医院或诊所名称">
                </div>
                <div class="form-group">
                    <label>医生</label>
                    <input type="text" name="doctor" placeholder="医生姓名">
                </div>
            </div>

            <div class="form-group">
                <label>诊断结果</label>
                <textarea name="diagnosis" placeholder="诊断结果描述"></textarea>
            </div>

            <div class="form-group">
                <label>治疗方案</label>
                <textarea name="treatment" placeholder="治疗方案描述"></textarea>
            </div>

            <div class="form-group">
                <label>用药情况</label>
                <textarea name="medication" placeholder="用药名称、剂量、频率等"></textarea>
            </div>

            <div class="form-row">
                <div class="form-group">
                    <label>费用</label>
                    <input type="text" name="expense" placeholder="如：约200元">
                </div>
                <div class="form-group">
                    <label>下次复查日期</label>
                    <input type="date" name="nextFollowUpDate">
                </div>
            </div>

            <div class="form-row">
                <div class="form-group">
                    <label>处方单照片</label>
                    <input type="file" name="prescriptionFile" accept="image/*">
                </div>
                <div class="form-group">
                    <label>诊断报告</label>
                    <!-- 文件字段名与Controller保持一致 -->
                    <input type="file" name="reportFile" accept="image/*">
                </div>
            </div>

            <div class="form-group">
                <label>备注</label>
                <textarea name="remark" placeholder="其他备注信息"></textarea>
            </div>

            <button type="submit" class="btn-submit">保存记录</button>
        </form>
    </div>
</div>
</body>
</html>