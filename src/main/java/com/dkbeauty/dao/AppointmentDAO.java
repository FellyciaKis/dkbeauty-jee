package com.dkbeauty.dao;

import com.dkbeauty.model.Appointment;
import com.dkbeauty.util.JPAUtil;

import javax.persistence.EntityManager;
import java.util.List;

public class AppointmentDAO extends GenericDAO<Appointment> {

    public AppointmentDAO() {
        super(Appointment.class);
    }

    public List<Appointment> findByClient(Long clientId) {
        EntityManager em = JPAUtil.getEntityManager();
        try {
            return em.createQuery("SELECT a FROM Appointment a WHERE a.client.id = :cid ORDER BY a.startDateTime ASC", Appointment.class)
                    .setParameter("cid", clientId)
                    .getResultList();
        } finally {
            em.close();
        }
    }

    public List<Appointment> findByEmployee(Long employeeId) {
        EntityManager em = JPAUtil.getEntityManager();
        try {
            return em.createQuery("SELECT a FROM Appointment a WHERE a.employee.id = :eid ORDER BY a.startDateTime ASC", Appointment.class)
                    .setParameter("eid", employeeId)
                    .getResultList();
        } finally {
            em.close();
        }
    }
}
