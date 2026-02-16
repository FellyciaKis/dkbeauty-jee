<%@ page import="com.dkbeauty.model.Appointment" %>
<%@ page import="com.dkbeauty.model.ServiceItem" %>
<%@ page import="java.util.List" %>
<%@ page contentType="text/html;charset=UTF-8" %>

<%
    Appointment appt = (Appointment) request.getAttribute("appointment");
    List<ServiceItem> services = (List<ServiceItem>) request.getAttribute("services");

    if (appt == null || services == null) {
        out.println("<h2>Erreur : rendez-vous ou services introuvables !</h2>");
        return;
    }
%>

<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title>Modifier Rendez-vous - DKbeauty</title>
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

        h2 { color: #c2185b; margin-bottom: 20px; }

        form select, form input, form button {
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

        .links a {
            display:block;
            margin-top:20px;
            color:#c2185b;
            text-decoration:none;
            font-weight:bold;
        }

        .links a:hover { text-decoration:underline; }
    </style>
</head>
<body>
<div class="container">
    <h2><i class="fa-solid fa-pen"></i> Modifier RDV</h2>

    <form method="post" action="<%= request.getContextPath() %>/appointments">
        <input type="hidden" name="id" value="<%= appt.getId() %>"/>

        <label>Service</label>
        <select name="serviceId">
            <% for(ServiceItem s : services) { %>
            <option value="<%= s.getId() %>" <%= s.getId().equals(appt.getService().getId()) ? "selected" : "" %>>
                <%= s.getName() %>
            </option>
            <% } %>
        </select>

        <label>Date et Heure</label>
        <input type="datetime-local" name="startDateTime"
               value="<%= appt.getStartDateTime().toString().replace(' ', 'T') %>" required/>

        <button type="submit"><i class="fa-solid fa-pen"></i> Modifier RDV</button>
    </form>

    <div class="links">
        <a href="<%= request.getContextPath() %>/appointments"><i class="fa-solid fa-arrow-left"></i> Retour</a>
    </div>
</div>
</body>
</html>
