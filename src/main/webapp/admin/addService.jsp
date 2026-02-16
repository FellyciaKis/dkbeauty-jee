<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="com.dkbeauty.model.ServiceItem" %>
<%@ page import="java.util.List" %>
<%
    String error = (String) request.getAttribute("error");
%>

<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title>Ajouter Service - DKbeauty</title>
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
        }

        h2 { color: #c2185b; margin-bottom: 20px; }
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
        .error { color: red; margin-bottom: 15px; }
        .links a {
            display: block;
            margin-top: 20px;
            color: #c2185b;
            font-weight: bold;
            text-decoration: none;
        }
        .links a:hover { text-decoration: underline; }
    </style>
</head>
<body>
<div class="container">
    <h2><i class="fa-solid fa-plus"></i> Ajouter Service</h2>

    <% if (error != null) { %>
    <div class="error"><%= error %></div>
    <% } %>

    <form method="post" action="<%= request.getContextPath() %>/services">
        <input type="hidden" name="id" value=""/>

        <input type="text" name="name" placeholder="Nom du service" required/>
        <input type="text" name="description" placeholder="Description" required/>
        <input type="number" name="durationMinutes" placeholder="Durée (min)" min="1" required/>
        <input type="number" step="0.01" name="price" placeholder="Prix" min="0" required/>

        <button type="submit" name="action" value="create">
            <i class="fa-solid fa-plus"></i> Ajouter
        </button>
    </form>

    <div class="links">
        <a href="<%= request.getContextPath() %>/services"><i class="fa-solid fa-arrow-left"></i> Retour</a>
    </div>
</div>
</body>
</html>
