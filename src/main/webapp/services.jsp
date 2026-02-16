<%@ page import="java.util.List" %>
<%@ page import="com.dkbeauty.model.ServiceItem" %>
<%@ page import="com.dkbeauty.model.User" %>
<%@ page contentType="text/html;charset=UTF-8" %>
<%
    User user = (User) session.getAttribute("user");
    List<ServiceItem> services = (List<ServiceItem>) request.getAttribute("services");
%>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title>DKbeauty | Services</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css"/>
    <style>
        * { box-sizing: border-box; }
        body {
            margin:0; padding:0; font-family:'Segoe UI',sans-serif;
            min-height:100vh; display:flex; justify-content:center; align-items:flex-start; padding-top:40px;
            background: url('<%= request.getContextPath() %>/images/img_1.png') no-repeat center center fixed;
            background-size: 120%; /* moins zoomé */
            animation: bgMove 20s infinite alternate linear;
        }

        @keyframes bgMove {
            0% { background-position: center top; }
            50% { background-position: center center; }
            100% { background-position: center bottom; }
        }

        .container {
            background: rgba(255,255,255,0.95); /* légèrement transparent pour voir le fond */
            width:800px; padding:40px; border-radius:16px;
            text-align:center; box-shadow:0 10px 25px rgba(0,0,0,0.15);
            position: relative;
        }

        h2 { color:#c2185b; margin-bottom:30px; font-size:32px; }

        .top-actions { position: relative; display: flex; align-items: center; margin-bottom: 30px; }

        .top-actions a { text-decoration:none; font-weight:bold; color:#c2185b; margin-right:15px; }
        .top-actions a:hover { text-decoration:underline; }

        .add-btn {
            position: absolute;
            right: 10px;
            color: #fff;
            background-color: #c2185b;
            width: 42px;
            height: 42px;
            border-radius: 50%;
            display: flex;
            justify-content: center;
            align-items: center;
            font-size: 22px;
            box-shadow: 0 4px 10px rgba(0,0,0,0.2);
            transition: transform 0.2s ease, background 0.2s ease;
            text-decoration: none;
        }
        .add-btn:hover { background-color: #a3154d; transform: scale(1.1); }
        .add-btn:active { background-color: #fff; color: #c2185b; }

        ul { list-style:none; padding:0; }
        .service-item {
            border:1px solid #ddd; border-radius:12px; padding:20px; margin-bottom:20px;
            text-align:left; transition:0.3s; display:flex; gap:15px;
            background: rgba(255,255,255,0.9);
        }
        .service-item:hover { box-shadow:0 5px 15px rgba(0,0,0,0.2); transform: translateY(-3px); transition: 0.3s; }
        .service-img {
            width: 80px;        /* largeur réduite */
            height: 60px;       /* hauteur réduite */
            border-radius: 8px;
            object-fit: contain; /* garde l'image entière sans zoom */
            transition: transform 0.3s ease;
        }

        .service-img:hover {
            transform: scale(1.05); /* léger zoom chic au hover */
        }



        .details { flex:1; }
        .details h3 { margin:0; color:#c2185b; }
        .details p { margin:5px 0; color:#555; }
        .details .info { font-size:14px; color:#777; margin-bottom:10px; }
        .details button { padding:10px 20px; border:none; border-radius:8px; background-color:#c2185b; color:#fff; font-weight:bold; cursor:pointer; }
        .details button:hover { background-color:#a3154d; }

        .back-link {
            display:block;
            margin-top:30px;
            text-decoration:none;
            color:#c2185b;
            font-weight:bold;
            font-size:16px;
        }
        .back-link:hover { text-decoration:underline; }

    </style>
</head>
<body>
<div class="container">
    <h2>Nos services</h2>

    <% if(user != null) { %>
    <div class="top-actions">

        <% if("CLIENT".equals(user.getRole())) { %>
        <a href="<%= request.getContextPath() %>/appointments">
            <i class="fa-solid fa-calendar-check"></i> Mes rendez-vous
        </a>
        <% } %>

        <% if("ADMIN".equals(user.getRole())) { %>
        <a href="<%= request.getContextPath() %>/appointments">
            <i class="fa-solid fa-list"></i> Rendez-vous
        </a>
        <a href="<%= request.getContextPath() %>/admin/addService.jsp" class="add-btn" title="Ajouter un service">
            <i class="fa-solid fa-plus"></i>
        </a>
        <% } %>
    </div>
    <% } %>

    <ul>
        <% for(ServiceItem s : services) { %>
        <li class="service-item">
            <img src="<%= request.getContextPath() %>/images/service-<%= s.getId() %>.png" alt="<%= s.getName() %>" class="service-img"/>

            <div class="details">
                <h3><%= s.getName() %></h3>
                <div class="info">
                    Durée : <%= s.getDurationMinutes() %> min - Prix : <%= s.getPrice() %> TND
                </div>
                <p><%= s.getDescription() %></p>

                <% if(user != null && "CLIENT".equals(user.getRole())) { %>
                <form method="get" action="<%= request.getContextPath() %>/createAppointment.jsp">
                    <input type="hidden" name="serviceId" value="<%= s.getId() %>" />
                    <button type="submit">Prendre RDV</button>
                </form>
                <% } %>
            </div>
        </li>
        <% } %>
    </ul>

    <a href="<%= request.getContextPath() %>/index.jsp" class="back-link">
        <i class="fa-solid fa-arrow-left"></i> Retour
    </a>

</div>
</body>
</html>
