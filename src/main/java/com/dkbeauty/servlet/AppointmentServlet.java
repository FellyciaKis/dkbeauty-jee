package com.dkbeauty.servlet;

import com.dkbeauty.dao.AppointmentDAO;
import com.dkbeauty.dao.ServiceDAO;
import com.dkbeauty.model.Appointment;
import com.dkbeauty.model.ServiceItem;
import com.dkbeauty.model.User;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.time.LocalDateTime;
import java.time.format.DateTimeFormatter;
import java.util.List;

@WebServlet("/appointments")
public class AppointmentServlet extends HttpServlet {

    private final AppointmentDAO appointmentDAO = new AppointmentDAO();
    private final ServiceDAO serviceDAO = new ServiceDAO();
    private final DateTimeFormatter fmt = DateTimeFormatter.ofPattern("yyyy-MM-dd'T'HH:mm");

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        HttpSession session = req.getSession(false);
        if (session == null || session.getAttribute("user") == null) {
            resp.sendRedirect(req.getContextPath() + "/login.jsp");
            return;
        }

        User user = (User) session.getAttribute("user");

        String action = req.getParameter("action");
        String idStr = req.getParameter("id");
        Long apptId = null;
        if (idStr != null) {
            try {
                apptId = Long.parseLong(idStr);
            } catch (NumberFormatException e) {
                apptId = null;
            }
        }

        if ("ADMIN".equals(user.getRole())) {
            // Actions admin : valider ou annuler
            if (action != null && apptId != null) {
                Appointment appt = appointmentDAO.find(apptId);
                if (appt != null) {
                    switch (action) {
                        case "validate":
                            appt.setStatus("CONFIRMED");
                            appointmentDAO.update(appt);
                            break;
                        case "cancel":
                            appt.setStatus("CANCELLED");
                            appointmentDAO.update(appt);
                            break;
                    }
                }
                resp.sendRedirect(req.getContextPath() + "/appointments");
                return;
            }
            req.setAttribute("appointments", appointmentDAO.findAll());
            req.getRequestDispatcher("/admin/appointments.jsp").forward(req, resp);

        } else { // CLIENT
            if (action != null && apptId != null) {
                Appointment appt = appointmentDAO.find(apptId);
                if (appt != null) {
                    if ("PENDING".equals(appt.getStatus())) {
                        // Seuls les rendez-vous PENDING peuvent être modifiés ou supprimés
                        switch (action) {
                            case "edit":
                                req.setAttribute("appointment", appt);
                                req.setAttribute("services", serviceDAO.findAll());
                                req.getRequestDispatcher("/client/editAppointment.jsp").forward(req, resp);
                                return;
                            case "delete":
                                appointmentDAO.delete(apptId);
                                resp.sendRedirect(req.getContextPath() + "/appointments");
                                return;
                        }
                    } else {
                        // Rendez-vous confirmé ou annulé → pas d'action possible
                        req.setAttribute("error", "Impossible de modifier ou supprimer un rendez-vous confirmé ou annulé.");
                        req.setAttribute("appointments", appointmentDAO.findByClient(user.getId()));
                        req.getRequestDispatcher("/client/appointments.jsp").forward(req, resp);
                        return;
                    }
                }
            }
            req.setAttribute("appointments", appointmentDAO.findByClient(user.getId()));
            req.getRequestDispatcher("/client/appointments.jsp").forward(req, resp);
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        HttpSession session = req.getSession(false);
        if (session == null || session.getAttribute("user") == null) {
            resp.sendRedirect(req.getContextPath() + "/login.jsp");
            return;
        }

        User user = (User) session.getAttribute("user");

        String serviceIdStr = req.getParameter("serviceId");
        String dateTimeStr = req.getParameter("startDateTime");

        if (serviceIdStr == null || dateTimeStr == null || serviceIdStr.isEmpty() || dateTimeStr.isEmpty()) {
            req.setAttribute("error", "Veuillez remplir tous les champs.");
            req.getRequestDispatcher("/services.jsp").forward(req, resp);
            return;
        }

        Long serviceId;
        LocalDateTime dt;
        try {
            serviceId = Long.parseLong(serviceIdStr);
            dt = LocalDateTime.parse(dateTimeStr, fmt);
        } catch (Exception e) {
            req.setAttribute("error", "ID de service ou date/heure invalide.");
            req.getRequestDispatcher("/services.jsp").forward(req, resp);
            return;
        }

        ServiceItem service = serviceDAO.find(serviceId);
        if (service == null) {
            req.setAttribute("error", "Service introuvable.");
            req.getRequestDispatcher("/services.jsp").forward(req, resp);
            return;
        }

        // Création ou modification du rendez-vous
        String apptIdStr = req.getParameter("id");
        Appointment ap;
        if (apptIdStr != null && !apptIdStr.isEmpty()) {
            Long apptId = Long.parseLong(apptIdStr);
            ap = appointmentDAO.find(apptId);
            if (ap != null && user.getId().equals(ap.getClient().getId()) && "PENDING".equals(ap.getStatus())) {
                // Seul un RDV PENDING peut être modifié
                ap.setService(service);
                ap.setStartDateTime(dt);
                ap.setDurationMinutes(service.getDurationMinutes());
                ap.setStatus("PENDING");
                appointmentDAO.update(ap);
            } else {
                req.setAttribute("error", "Impossible de modifier un rendez-vous confirmé ou annulé.");
                req.setAttribute("appointments", appointmentDAO.findByClient(user.getId()));
                req.getRequestDispatcher("/client/appointments.jsp").forward(req, resp);
                return;
            }
        } else {
            // Nouveau rendez-vous
            ap = new Appointment();
            ap.setClient(user);
            ap.setService(service);
            ap.setStartDateTime(dt);
            ap.setDurationMinutes(service.getDurationMinutes());
            ap.setStatus("PENDING");
            appointmentDAO.save(ap);
        }

        resp.sendRedirect(req.getContextPath() + "/appointments");
    }
}
