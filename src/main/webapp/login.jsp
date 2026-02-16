<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title>DKbeauty | Connexion</title>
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
            width: 420px;
            padding: 40px;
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

        h2 {
            color: #c2185b;
            margin-bottom: 20px;
            font-size: 28px;
        }

        h2 i { margin-right: 10px; color: #e91e63; }

        .error {
            background-color: #fdecea;
            color: #c62828;
            padding: 10px;
            border-radius: 8px;
            margin-bottom: 15px;
            font-size: 14px;
        }

        .success {
            background-color: #e0f7fa;
            color: #006064;
            padding: 10px;
            border-radius: 8px;
            margin-bottom: 15px;
            font-size: 14px;
        }

        .form-group {
            text-align: left;
            margin-bottom: 15px;
            position: relative;
        }

        .form-group label {
            display: block;
            font-size: 14px;
            margin-bottom: 5px;
            color: #555;
        }

        .form-group input {
            width: 100%;
            padding: 10px 40px 10px 10px;
            border-radius: 8px;
            border: 1px solid #ccc;
            font-size: 14px;
        }

        .form-group input:focus { outline: none; border-color: #c2185b; }

        .toggle-password {
            position: absolute;
            right: 12px;
            top: 38px;
            cursor: pointer;
            color: #999;
            transition: 0.3s;
        }

        .toggle-password:hover { color: #c2185b; }

        button {
            width: 100%;
            padding: 12px;
            border: none;
            border-radius: 8px;
            background-color: #c2185b;
            color: #fff;
            font-size: 15px;
            font-weight: bold;
            cursor: pointer;
            transition: 0.3s ease;
        }

        button:hover { background-color: #a3154d; }

        .links {
            margin-top: 20px;
            font-size: 14px;
        }

        .links a {
            color: #c2185b;
            text-decoration: none;
            font-weight: 500;
        }

        .links a:hover { text-decoration: underline; }
    </style>
    <script>
        function togglePassword() {
            const passwordInput = document.getElementById("password");
            const icon = document.getElementById("eyeIcon");

            if (passwordInput.type === "password") {
                passwordInput.type = "text";
                icon.classList.replace("fa-eye", "fa-eye-slash");
            } else {
                passwordInput.type = "password";
                icon.classList.replace("fa-eye-slash", "fa-eye");
            }
        }
    </script>
</head>

<body>
<div class="container">
    <h2>
        <i class="fa-solid fa-user-lock"></i>
        Connexion
    </h2>

    <!-- Affichage des erreurs -->
    <c:if test="${not empty error}">
        <div class="error">${error}</div>
    </c:if>

    <!-- Affichage des messages de succès -->
    <c:if test="${not empty message}">
        <div class="success">${message}</div>
    </c:if>

    <form method="post" action="${pageContext.request.contextPath}/auth">
        <input type="hidden" name="action" value="login"/>
        <div class="form-group">
            <label>Email</label>
            <input type="email" name="email" required/>
        </div>
        <div class="form-group">
            <label>Mot de passe</label>
            <input type="password" id="password" name="password" required/>
            <i class="fa-solid fa-eye toggle-password" id="eyeIcon" onclick="togglePassword()"></i>
        </div>
        <button type="submit">
            <i class="fa-solid fa-right-to-bracket"></i> Se connecter
        </button>
    </form>

    <div class="links">
        Pas encore de compte ?
        <a href="${pageContext.request.contextPath}/signup.jsp">S'inscrire</a>
    </div>
</div>
</body>
</html>
