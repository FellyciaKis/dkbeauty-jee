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
    <title>Gestion des RDV - Admin DKbeauty</title>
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
            box-shadow: 0 10px 25px rgba(0, 0, 0, 0.15);
        }

        h2 {
            color: #c2185b;
            margin-bottom: 25px;
        }

        .appointment-card {
            background: #f9f9f9;
            padding: 15px;
            border-radius: 10px;
            margin-bottom: 15px;
            display: flex;
            align-items: center;
            justify-content: space-between;
            box-shadow: 0 5px 10px rgba(0,0,0,0.05);
            transition: transform 0.3s, box-shadow 0.3s;
        }

        .appointment-card:hover {
            transform: translateY(-3px);
            box-shadow: 0 8px 20px rgba(0,0,0,0.15);
        }

        .details { text-align: left; flex: 1; }
        .details p { margin: 3px 0; }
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

        .validate { background-color: #4CAF50; }
        .cancel { background-color: #f44336; }
        .validate:hover { background-color: #3e8e41; }
        .cancel:hover { background-color: #d32f2f; }
        .back-link {           /* <-- ajouter le point ici pour la classe */
            display: block;
            margin-top: 30px;
            text-decoration: none;
            color: #c2185b;   /* rose */
            font-weight: bold;
            font-size: 16px;
        }

        .back-link:hover {
            text-decoration: underline;
        }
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
    <h2>Liste des Rendez-vous</h2>

    <% if (appointments == null || appointments.isEmpty()) { %>
    <p>Aucun rendez-vous pour le moment.</p>
    <% } else { %>
    <% for (Appointment a : appointments) { %>
    <div class="appointment-card">
        <div class="details">
            <p><strong>Client :</strong> <%= a.getClient().getName() %></p>
            <p><strong>Service :</strong> <%= a.getService().getName() %></p>
            <p><strong>Date :</strong> <%= a.getStartDateTime() %></p>
            <p><strong>Durée :</strong> <%= a.getDurationMinutes() %> min</p>
            <p class="status"><strong>Statut :</strong> <%= a.getStatus() %></p>
        </div>
        <div class="actions">
            <a href="javascript:void(0);" class="validate"
               onclick="confirmAction('valider', '<%= request.getContextPath() %>/appointments?action=validate&id=<%= a.getId() %>')">
                <i class="fa-solid fa-check"></i>
            </a>
            <a href="javascript:void(0);" class="cancel"
               onclick="confirmAction('annuler', '<%= request.getContextPath() %>/appointments?action=cancel&id=<%= a.getId() %>')">
                <i class="fa-solid fa-xmark"></i>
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
