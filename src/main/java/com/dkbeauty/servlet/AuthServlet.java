package com.dkbeauty.servlet;

import com.dkbeauty.dao.UserDAO;
import com.dkbeauty.model.User;
import org.mindrot.jbcrypt.BCrypt;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;

@WebServlet("/auth")
public class AuthServlet extends HttpServlet {
    private final UserDAO userDAO = new UserDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String action = req.getParameter("action");
        if ("logout".equals(action)) {
            req.getSession().invalidate();
            resp.sendRedirect(req.getContextPath() + "/index.jsp");
        } else {
            resp.sendRedirect(req.getContextPath() + "/login.jsp");
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String action = req.getParameter("action");

        if ("login".equals(action)) {
            String email = req.getParameter("email");
            String password = req.getParameter("password");

            User u = userDAO.findByEmail(email); // récupère utilisateur complet depuis DB
            if (u != null && u.getPasswordHash() != null && BCrypt.checkpw(password, u.getPasswordHash())) {
                HttpSession s = req.getSession();
                s.setAttribute("user", u);
                resp.sendRedirect(req.getContextPath() + "/index.jsp");
            } else {
                req.setAttribute("error", "Email ou mot de passe invalide");
                req.getRequestDispatcher("/login.jsp").forward(req, resp);
            }

        } else if ("signup".equals(action)) {
            String name = req.getParameter("name");
            String email = req.getParameter("email");
            String password = req.getParameter("password");

            if (userDAO.findByEmail(email) != null) {
                req.setAttribute("error", "Email déjà utilisé");
                req.getRequestDispatcher("/signup.jsp").forward(req, resp);
                return;
            }

            String hash = BCrypt.hashpw(password, BCrypt.gensalt());
            User newUser = new User(name, email, hash, "CLIENT");
            userDAO.save(newUser);

            // Récupérer l’utilisateur enregistré pour avoir l’ID correct
            User registered = userDAO.findByEmail(email);

            HttpSession s = req.getSession();
            s.setAttribute("user", registered);

            req.setAttribute("message", "Inscription réussie !");
            resp.sendRedirect(req.getContextPath() + "/index.jsp");
        }
    }
}
