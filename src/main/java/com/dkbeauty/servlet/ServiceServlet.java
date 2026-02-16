package com.dkbeauty.servlet;

import com.dkbeauty.dao.ServiceDAO;
import com.dkbeauty.model.ServiceItem;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.util.List;

@WebServlet("/services")
public class ServiceServlet extends HttpServlet {

    private final ServiceDAO dao = new ServiceDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        List<ServiceItem> services = dao.findAll();

        // Si la base est vide, ajouter 5 services fictifs avec ID
        if (services.isEmpty()) {
            services.add(new ServiceItem(1L, "Tresse Africaine", "Tresses fines et soignées", 60, 1500));
            services.add(new ServiceItem(2L, "Coloration", "Coloration semi-permanente", 90, 2500));
            services.add(new ServiceItem(3L, "Manucure", "Soins des ongles et vernis", 45, 800));
            services.add(new ServiceItem(4L, "Pédicure", "Soin complet des pieds", 50, 1000));
            services.add(new ServiceItem(5L, "Massage relaxant", "Massage complet du corps", 60, 3000));
        }

        req.setAttribute("services", services);
        req.getRequestDispatcher("/services.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String action = req.getParameter("action");

        if ("create".equals(action) || action == null) {
            try {
                String idStr = req.getParameter("id");
                Long id = (idStr != null && !idStr.isEmpty()) ? Long.parseLong(idStr) : null;

                String name = req.getParameter("name");
                String desc = req.getParameter("description");
                int dur = Integer.parseInt(req.getParameter("durationMinutes"));
                double price = Double.parseDouble(req.getParameter("price"));

                ServiceItem s;
                if (id != null) {
                    s = new ServiceItem(id, name, desc, dur, price);
                } else {
                    s = new ServiceItem(id,name, desc, dur, price);
                }

                dao.save(s);
            } catch (NumberFormatException e) {
                resp.sendError(HttpServletResponse.SC_BAD_REQUEST, "Paramètres invalides : " + e.getMessage());
                return;
            }
        } else if ("delete".equals(action)) {
            try {
                Long id = Long.parseLong(req.getParameter("id"));
                dao.delete(id);
            } catch (NumberFormatException e) {
                resp.sendError(HttpServletResponse.SC_BAD_REQUEST, "ID invalide pour suppression");
                return;
            }
        }

        resp.sendRedirect(req.getContextPath() + "/services");
    }
}
