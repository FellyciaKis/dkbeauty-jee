package com.dkbeauty.servlet;

import com.dkbeauty.dao.EmployeeDAO;
import com.dkbeauty.dao.ServiceDAO;
import com.dkbeauty.model.Employee;
import com.dkbeauty.model.ServiceItem;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.util.Arrays;
import java.util.List;
import java.util.stream.Collectors;

@WebServlet("/admin/employees")
public class EmployeeServlet extends HttpServlet {
    private final EmployeeDAO dao = new EmployeeDAO();
    private final ServiceDAO serviceDAO = new ServiceDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        List<Employee> list = dao.findAll();
        List<ServiceItem> services = serviceDAO.findAll();
        req.setAttribute("employees", list);
        req.setAttribute("services", services);
        req.getRequestDispatcher("/admin/employees.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String action = req.getParameter("action");
        if ("create".equals(action)) {
            String name = req.getParameter("name");
            String[] serviceIds = req.getParameterValues("serviceIds");
            int from = Integer.parseInt(req.getParameter("fromHour"));
            int to = Integer.parseInt(req.getParameter("toHour"));
            List<ServiceItem> specs = (serviceIds == null) ? List.of()
                    : Arrays.stream(serviceIds).map(id -> serviceDAO.find(Long.parseLong(id))).collect(Collectors.toList());
            Employee e = new Employee(name, specs, from, to);
            dao.save(e);
        } else if ("delete".equals(action)) {
            Long id = Long.parseLong(req.getParameter("id"));
            dao.delete(id);
        } else if ("update".equals(action)) {
            Long id = Long.parseLong(req.getParameter("id"));
            Employee e = dao.find(id);
            if (e != null) {
                e.setName(req.getParameter("name"));
                String[] serviceIds = req.getParameterValues("serviceIds");
                List<ServiceItem> specs = (serviceIds == null) ? List.of()
                        : Arrays.stream(serviceIds).map(sid -> serviceDAO.find(Long.parseLong(sid))).collect(Collectors.toList());
                e.setSpecialties(specs);
                e.setAvailableFromHour(Integer.parseInt(req.getParameter("fromHour")));
                e.setAvailableToHour(Integer.parseInt(req.getParameter("toHour")));
                dao.update(e);
            }
        }
        resp.sendRedirect(req.getContextPath() + "/admin/employees");
    }
}
