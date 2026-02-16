<%@ page import="com.dkbeauty.model.Appointment" %>
<%@ page import="java.util.List" %>
<%@ page contentType="text/html;charset=UTF-8" %>

<%
    List<Appointment> appointments = (List<Appointment>) request.getAttribute("appointments");
%>

<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title>Mes Rendez-vous - Client DKbeauty</title>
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
            align-items: flex-start;
            padding-top: 30px;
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
            width: 500px;
            padding: 30px;
            border-radius: 16px;
            text-align: center;
            box-shadow: 0 10px 25px rgba(0,0,0,0.15);
        }

        h2 { color: #c2185b; margin-bottom: 25px; }

        .appointment-card {
            background: rgba(249,249,249,0.9);
            padding: 15px;
            border-radius: 10px;
            margin-bottom: 15px;
            display: flex;
            align-items: center;
            gap: 15px;
            box-shadow: 0 5px 10px rgba(0,0,0,0.05);
            transition: transform 0.3s ease, box-shadow 0.3s ease;
        }
        .appointment-card:hover {
            transform: translateY(-3px);
            box-shadow: 0 8px 20px rgba(0,0,0,0.15);
        }

        .service-img {
            width: 100px;
            height: 70px;
            border-radius: 8px;
            object-fit: cover;
            transition: transform 0.3s ease;
        }
        .service-img:hover { transform: scale(1.05); }

        .details { flex: 1; text-align: left; }
        .details p { margin: 4px 0; }
        .status { font-weight: bold; color: #c2185b; }

        .actions a {
            margin-left: 5px;
            padding: 6px 12px;
            border-radius: 8px;
            text-decoration: none;
            color: white;
            font-size: 14px;
            transition: 0.3s;
        }
        .edit { background-color: #4CAF50; }
        .delete { background-color: #f44336; }
        .edit:hover { background-color: #3e8e41; }
        .delete:hover { background-color: #d32f2f; }
        .back-link {
            display: block;
            margin-top: 30px;
            text-decoration: none;
            color: #c2185b;
            font-weight: bold;
            font-size: 16px;
        }
        .back-link:hover { text-decoration: underline; }
    </style>
    <script>
        function confirmAction(action, url) {
            if (confirm("Voulez-vous vraiment " + action + " ce rendez-vous ?")) {
                window.location.href = url;
            }
        }
    </script>
</head>
<body>
<div class="container">
    <h2>Mes Rendez-vous</h2>

    <% if (appointments == null || appointments.isEmpty()) { %>
    <p>Vous n'avez aucun rendez-vous.</p>
    <% } else { %>
    <% for (Appointment a : appointments) { %>
    <div class="appointment-card">
        <img src="<%= request.getContextPath() %>/images/service-<%= a.getService().getId() %>.png"
             alt="<%= a.getService().getName() %>" class="service-img"/>
        <div class="details">
            <p><strong>Service :</strong> <%= a.getService().getName() %></p>
            <p><strong>Date :</strong> <%= a.getStartDateTime() %></p>
            <p><strong>Durée :</strong> <%= a.getDurationMinutes() %> min</p>
            <p class="status"><strong>Statut :</strong> <%= a.getStatus() %></p>
        </div>
        <div class="actions">
            <a href="javascript:void(0);" class="edit"
                    <% if(!"PENDING".equals(a.getStatus())) { %>
               style="pointer-events: none; opacity: 0.5;"
                    <% } else { %>
               onclick="confirmAction('modifier', '<%= request.getContextPath() %>/appointments?action=edit&id=<%= a.getId() %>')"
                    <% } %>>
                <i class="fa-solid fa-pen"></i>
            </a>
            <a href="javascript:void(0);" class="delete"
                    <% if(!"PENDING".equals(a.getStatus())) { %>
               style="pointer-events: none; opacity: 0.5;"
                    <% } else { %>
               onclick="confirmAction('supprimer', '<%= request.getContextPath() %>/appointments?action=delete&id=<%= a.getId() %>')"
                    <% } %>>
                <i class="fa-solid fa-trash"></i>
            </a>
        </div>
    </div>
    <% } %>
    <% } %>

    <a href="<%= request.getContextPath() %>/index.jsp" class="back-link">
        <i class="fa-solid fa-arrow-left"></i> Retour
    </a>
</div>
</body>
</html>
