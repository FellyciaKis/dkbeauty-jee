<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<html>
<head><title>Employés</title></head>
<body>
<h2>Employés</h2>
<p><a href="${pageContext.request.contextPath}/admin/services">Gérer services</a></p>
<table border="1" cellpadding="5">
    <tr><th>Nom</th><th>Spécialités</th><th>Heures</th><th>Actions</th></tr>
    <c:forEach items="${employees}" var="e">
        <tr>
            <td>${e.name}</td>
            <td>
                <c:forEach items="${e.specialties}" var="s">${s.name}<br/></c:forEach>
            </td>
            <td>${e.availableFromHour} - ${e.availableToHour}</td>
            <td>
                <form method="post" action="${pageContext.request.contextPath}/admin/employees" style="display:inline;">
                    <input type="hidden" name="action" value="delete"/>
                    <input type="hidden" name="id" value="${e.id}"/>
                    <button type="submit" onclick="return confirm('Supprimer cet employé ?')">Supprimer</button>
                </form>
            </td>
        </tr>
    </c:forEach>
</table>

<h3>Ajouter un employé</h3>
<form method="post" action="${pageContext.request.contextPath}/admin/employees">
    <input type="hidden" name="action" value="create" />
    Nom: <input name="name" required/><br/>
    Services:<br/>
    <c:forEach items="${services}" var="s"><input type="checkbox" name="serviceIds" value="${s.id}"/> ${s.name}<br/></c:forEach>
    De: <input name="fromHour" type="number" min="0" max="23" value="9"/> A: <input name="toHour" type="number" min="0" max="23" value="18"/><br/>
    <button type="submit">Ajouter</button>
</form>
</body>
</html>
