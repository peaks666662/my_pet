<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<html>
<head>
    <title>提交领养申请</title>
</head>
<body>
<h2>申请领养：${animal.animalName}</h2>
<c:if test="${not empty errorMsg}">
    <p style="color:red;">${errorMsg}</p>
</c:if>
<form action="${pageContext.request.contextPath}/apply/submit" method="post">
    <input type="hidden" name="animalId" value="${animal.id}">
    <div>
        <label>申请说明：</label>
        <textarea name="description" rows="3" cols="50" required></textarea>
    </div>
    <button type="submit">提交申请</button>
</form>
</body>
</html>