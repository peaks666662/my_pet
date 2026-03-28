<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>新增救助记录</title>
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }
        body { font-family: 'Microsoft YaHei', sans-serif; background: #f5f5f5; padding: 20px; }
        .container { max-width: 800px; margin: 0 auto; }
        .back-link { color: #3498db; text-decoration: none; margin-bottom: 20px; display: inline-block; }
        h1 { color: #333; margin-bottom: 20px; }
        .form-card { background: white; border-radius: 10px; padding: 30px; box-shadow: 0 2px 10px rgba(0,0,0,0.1); }
        .section-title { font-size: 16px; color: #3498db; margin: 20px 0 15px; padding-bottom: 10px; border-bottom: 1px solid #eee; }
        .form-group { margin-bottom: 15px; }
        .form-group label { display: block; color: #333; margin-bottom: 8px; }
        .form-group input, .form-group textarea { width: 100%; padding: 10px; border: 1px solid #ddd; border-radius: 5px; }
        .form-group textarea { height: 80px; resize: vertical; }
        .form-row { display: grid; grid-template-columns: repeat(2, 1fr); gap: 15px; }
        .btn-submit { width: 100%; padding: 12px; background: #27ae60; color: white; border: none; border-radius: 5px; font-size: 16px; cursor: pointer; margin-top: 20px; }
        .required { color: #e74c3c; }
    </style>
</head>
<body>
    <div class="container">
        <a href="/rescue/list" class="back-link">← 返回救助列表</a>
        <h1>🆘 新增救助记录</h1>
        
        <div class="form-card">
            <form action="/rescue/add" method="post" enctype="multipart/form-data">
                
                <div class="section-title">📍 发现信息</div>
                <div class="form-row">
                    <div class="form-group">
                        <label>发现人姓名 <span class="required">*</span></label>
                        <input type="text" name="finderName" required>
                    </div>
                    <div class="form-group">
                        <label>发现人电话</label>
                        <input type="text" name="finderPhone">
                    </div>
                </div>
                <div class="form-row">
                    <div class="form-group">
                        <label>发现人学号</label>
                        <input type="text" name="finderStudentId">
                    </div>
                    <div class="form-group">
                        <label>发现时间 <span class="required">*</span></label>
                        <input type="datetime-local" name="findTime" required>
                    </div>
                </div>
                <div class="form-group">
                    <label>发现地点 <span class="required">*</span></label>
                    <input type="text" name="findLocation" placeholder="如：教学楼A座后门" required>
                </div>
                <div class="form-group">
                    <label>发现时动物状况</label>
                    <textarea name="findDescription" placeholder="描述发现时动物的状态（受伤情况、精神状态等）"></textarea>
                </div>
                
                <div class="section-title">🚑 救助信息</div>
                <div class="form-row">
                    <div class="form-group">
                        <label>救助人姓名</label>
                        <input type="text" name="rescuerName">
                    </div>
                    <div class="form-group">
                        <label>救助人电话</label>
                        <input type="text" name="rescuerPhone">
                    </div>
                </div>
                <div class="form-group">
                    <label>救助时间</label>
                    <input type="datetime-local" name="rescueTime">
                </div>
                <div class="form-group">
                    <label>救助过程</label>
                    <textarea name="rescueProcess" placeholder="描述救助的过程"></textarea>
                </div>
                <div class="form-group">
                    <label>初始健康状况</label>
                    <input type="text" name="initialCondition" placeholder="如：左前腿受伤，精神尚可">
                </div>
                <div class="form-group">
                    <label>紧急处理措施</label>
                    <textarea name="emergencyTreatment" placeholder="如：简单包扎、喂水等"></textarea>
                </div>
                
                <div class="section-title">📷 照片上传</div>
                <div class="form-group">
                    <label>救助照片（可多选）</label>
                    <input type="file" name="photos" multiple accept="image/*">
                </div>
                
                <button type="submit" class="btn-submit">提交救助记录</button>
            </form>
        </div>
    </div>
</body>
</html>
