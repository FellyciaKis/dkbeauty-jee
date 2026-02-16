<%@ page import="com.dkbeauty.dao.ServiceDAO" %>
<%@ page import="com.dkbeauty.model.ServiceItem" %>
<%@ page import="java.time.LocalDateTime" %>
<%@ page import="java.time.format.DateTimeFormatter" %>
<%@ page contentType="text/html;charset=UTF-8" %>

<%
    String sid = request.getParameter("serviceId");
    if (sid == null || sid.trim().isEmpty()) {
        out.println("<h2>Erreur : aucun service sélectionné !</h2>");
        return;
    }

    ServiceDAO dao = new ServiceDAO();
    ServiceItem s = dao.find(Long.parseLong(sid));
    if (s == null) {
        out.println("<h2>Erreur : service introuvable !</h2>");
        return;
    }

    // Date et heure minimum (aujourd'hui)
    LocalDateTime now = LocalDateTime.now();
    String minDateTime = now.format(DateTimeFormatter.ofPattern("yyyy-MM-dd'T'HH:mm"));
%>

<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title>Prendre RDV - DKbeauty</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css"/>
    <style>
        * { box-sizing: border-box; }

        body {
            margin: 0;
            padding: 0;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            min-height: 100vh;
            display: flex;
            justify-content: center;
            align-items: center;
            background: url('<%= request.getContextPath() %>/images/img_1.png') no-repeat center center fixed;
            background-size: 120%;
            animation: bgMove 20s infinite alternate linear;
        }

        @keyframes bgMove {
            0% { background-position: center top; }
            50% { background-position: center center; }
            100% { background-position: center bottom; }
        }

        .container {
            background: rgba(255,255,255,0.95);
            width: 400px;
            padding: 30px;
            border-radius: 16px;
            text-align: center;
            box-shadow: 0 10px 25px rgba(0,0,0,0.15);
            position: relative;
            animation: float 5s infinite alternate ease-in-out;
        }

        @keyframes float {
            0% { transform: translateY(0); }
            50% { transform: translateY(-5px); }
            100% { transform: translateY(0); }
        }

        h2 { color: #c2185b; margin-bottom: 15px; }

        .service-img {
            width: 100%;
            max-height: 250px;
            object-fit: cover;
            border-radius: 10px;
            margin-bottom: 15px;
            transition: transform 0.3s ease;
        }

        .service-img:hover { transform: scale(1.05); }

        form input, form button {
            width: 100%;
            padding: 12px;
            margin: 10px 0;
            border-radius: 8px;
            border: 1px solid #ccc;
            font-size: 16px;
        }

        form button {
            background-color: #c2185b;
            color: white;
            border: none;
            cursor: pointer;
            font-weight: bold;
            transition: 0.3s;
        }

        form button:hover { background-color: #a3154d; }

        .service-name {
            font-weight: bold;
            font-size: 18px;
            margin-top: 10px;
            color: #c2185b;
        }
    </style>
</head>
<body>
<div class="container">
    <h2>Prendre RDV</h2>

    <!-- Image du service -->
    <img src="<%= request.getContextPath() %>/images/service-<%= s.getId() %>.png"
         alt="<%= s.getName() %>" class="service-img"/>

    <!-- Formulaire de rendez-vous -->
    <form method="post" action="<%= request.getContextPath() %>/appointments">
        <input type="hidden" name="serviceId" value="<%= s.getId() %>"/>
        <input type="datetime-local" name="startDateTime" required min="<%= minDateTime %>"/>
        <button type="submit"><i class="fa-solid fa-calendar-check"></i> Demander RDV</button>
    </form>

    <div class="service-name"><%= s.getName() %></div>
</div>
</body>
</html>
