<%@ page import="java.util.List" %>
<%@ page import="com.dkbeauty.model.ServiceItem" %>
<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title>DKbeauty | Services</title>
    <link rel="stylesheet"
          href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css"/>
    <style>
        * { box-sizing: border-box; }
        body {
            margin: 0;
            padding: 0;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: linear-gradient(135deg, #f8cdda, #f1a7c5);
            min-height: 100vh;
            display: flex;
            justify-content: center;
            align-items: flex-start;
            padding-top: 40px;
        }
        .container {
            background: #ffffff;
            width: 800px;
            padding: 40px;
            border-radius: 16px;
            text-align: center;
            box-shadow: 0 10px 25px rgba(0, 0, 0, 0.15);
        }
        h2 { color: #c2185b; margin-bottom: 30px; font-size: 32px; }
        .message { background-color: #e0f7fa; color: #006064; padding: 10px; border-radius: 8px; margin-bottom: 15px; }
        .error { background-color: #fdecea; color: #c62828; padding: 10px; border-radius: 8px; margin-bottom: 15px; }
        .services-list { list-style: none; padding: 0; }
        .service-item {
            border: 1px solid #ddd;
            border-radius: 12px;
            padding: 20px;
            margin-bottom: 20px;
            text-align: left;
            transition: 0.3s;
        }
        .service-item:hover { box-shadow: 0 5px 15px rgba(0,0,0,0.1); }
        .service-item h3 { margin: 0; color: #c2185b; }
        .service-item p { margin: 10px 0; color: #555; }
        .service-item .details { font-size: 14px; color: #777; margin-bottom: 10px; }
        .service-item button {
            padding: 10px 20px;
            border: none;
            border-radius: 8px;
            background-color: #c2185b;
            color: #fff;
            font-weight: bold;
            cursor: pointer;
        }
        .service-item button:hover { background-color: #a3154d; }
    </style>
</head>
<body>
<div class="container">
    <h2>Nos services</h2>
    <c:if test="${not empty message}"><div class="message">${message}</div></c:if>
    <c:if test="${not empty error}"><div class="error">${error}</div></c:if>

    <ul class="services-list">
        <c:forEach items="${services}" var="s" begin="0" end="4">
            <li class="service-item">
                <h3>${s.name}</h3>
                <div class="details">
                    Durée : ${s.durationMinutes} min - Prix : ${s.price} TND
                </div>
                <p>${s.description}</p>
                <form method="get" action="${pageContext.request.contextPath}/createAppointment.jsp">
                    <input type="hidden" name="serviceId" value="${s.id}" />
                    <button type="submit">Prendre RDV</button>
                </form>

            </li>
        </c:forEach>
    </ul>
</div>
</body>
</html>
