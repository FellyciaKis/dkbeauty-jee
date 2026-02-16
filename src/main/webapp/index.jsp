<%@ page import="com.dkbeauty.model.User" %>
<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title>DKbeauty | Accueil</title>
    <!-- Font Awesome -->
    <link rel="stylesheet"
          href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css"/>
    <style>
        body {
            margin: 0;
            padding: 0;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            min-height: 100vh;
            display: flex;
            justify-content: center;
            align-items: center;
            background: url('<%= request.getContextPath() %>/images/img_1.png') no-repeat center center fixed;
            background-size: cover;
            animation: bgMove 20s infinite alternate linear;
            position: relative;
        }

        @keyframes bgMove {
            0% { background-position: center top; }
            50% { background-position: center center; }
            100% { background-position: center bottom; }
        }

        /* Barre connexion/deconnexion en haut à droite */
        .top-right {
            position: absolute;
            top: 20px;
            right: 30px;
        }

        .top-right a {
            text-decoration: none;
            font-weight: bold;
            color: #fff;
            margin-left: 15px;
            padding: 6px 12px;
            border-radius: 6px;
            background: rgba(194,24,91,0.8);
            transition: 0.3s ease;
        }

        .top-right a:hover {
            background: rgba(194,24,91,1);
        }

        /* Contenu principal : image à gauche, texte à droite */
        .main-content {
            display: flex;
            align-items: center;
            justify-content: center;
            width: 80%;
            max-width: 1000px;
        }

        .left {
            flex: 1;
            background: url('<%= request.getContextPath() %>/images/service-1.png') no-repeat center center;
            background-size: cover;  /* prend presque toute la zone */
            height: 600px;           /* hauteur augmentée */
            margin-right: 80px;      /* espace entre image et description */
            margin-left: -100px;      /* décale légèrement à gauche */
            border-radius: 16px;
            box-shadow: 0 10px 25px rgba(0,0,0,0.2);
            transition: transform 0.5s ease, box-shadow 0.5s ease;
            animation: float 15s infinite alternate ease-in-out;
        }

        /* effet flottant */
        @keyframes float {
            0% { transform: scale(1) translateY(0); }
            50% { transform: scale(1.03) translateY(-10px); }
            100% { transform: scale(1) translateY(0); }
        }

        .left:hover {
            transform: scale(1.06) translateY(-5px);
            box-shadow: 0 15px 35px rgba(0,0,0,0.25);
        }


        .right {
            flex: 1;
            color: #fff;
        }

        .right h1 {
            font-size: 48px;
            margin-bottom: 20px;
        }

        .right p {
            font-size: 18px;
            line-height: 1.6;
            margin-bottom: 30px;
        }

        .btn-primary {
            display: inline-block;
            background-color: #c2185b;
            color: #fff;
            text-decoration: none;
            padding: 12px 25px;
            border-radius: 8px;
            font-weight: bold;
            transition: 0.3s ease;
        }

        .btn-primary:hover {
            background-color: #a3154d;
            transform: scale(1.05);
        }

    </style>
</head>
<body>

<%
    User user = (User) session.getAttribute("user");
%>

<!-- Connexion / Déconnexion en haut à droite -->
<div class="top-right">
    <% if (user == null) { %>
    <a href="<%= request.getContextPath() %>/login.jsp">Se connecter</a>
    <a href="<%= request.getContextPath() %>/signup.jsp">S'inscrire</a>
    <% } else { %>
    <span style="font-weight:bold; margin-right:10px;">Bonjour, <%= user.getName() %></span>
    <a href="<%= request.getContextPath() %>/auth?action=logout">Déconnexion</a>
    <% } %>
</div>

<!-- Contenu principal -->
<div class="main-content">
    <div class="left">
        <!-- Image de DKbeauty -->
    </div>
    <div class="right">
        <h1>✨ DKbeauty</h1>
        <p>
            Bienvenue chez DKbeauty ! Révélez l’éclat de votre beauté naturelle grâce à nos experts en coiffure, manucure et soins esthétiques. Laissez-vous choyer dans un univers où élégance et qualité se conjuguent pour une expérience unique et inoubliable...
        </p>
        <a href="<%= request.getContextPath() %>/services" class="btn-primary">
            Voir les services
        </a>
    </div>
</div>

</body>
</html>
