<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html>
<head>
    <title>Danh sach nhan vien</title>
</head>
<body>
<h1>Danh sach nhan vien phong Dao tao</h1>

<table>
    <thead>
    <tr>
        <th>ID</th>
        <th>Ho ten</th>
        <th>Phong ban</th>
        <th>Luong</th>
        <th>Danh gia</th>
    </tr>
    </thead>
    <tbody>
    <c:forEach var="employee" items="${employees}">
        <tr>
            <td>${employee.id}</td>
            <td>${employee.fullName}</td>
            <td>${employee.department}</td>
            <td>${employee.salary}</td>
            <td>
                <c:choose>
                    <c:when test="${employee.salary >= 10000}">
                        Muc luong cao
                    </c:when>
                    <c:otherwise>
                        Muc luong co ban
                    </c:otherwise>
                </c:choose>
            </td>
        </tr>
    </c:forEach>
    </tbody>
</table>
</body>
</html>
