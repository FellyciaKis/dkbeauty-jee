package com.dkbeauty.dao;

import com.dkbeauty.model.Employee;
import com.dkbeauty.util.JPAUtil;
import javax.persistence.EntityManager;

import java.util.List;

public class EmployeeDAO extends GenericDAO<Employee> {
    public EmployeeDAO() { super(Employee.class); }

    public List<Employee> findAllByService(Long serviceId) {
        EntityManager em = JPAUtil.getEntityManager();
        try {
            return em.createQuery("SELECT e FROM Employee e JOIN e.specialties s WHERE s.id = :sid", Employee.class)
                     .setParameter("sid", serviceId).getResultList();
        } finally { em.close(); }
    }
}
