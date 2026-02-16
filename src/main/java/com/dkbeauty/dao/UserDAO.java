package com.dkbeauty.dao;

import com.dkbeauty.model.User;
import com.dkbeauty.util.JPAUtil;
import javax.persistence.EntityManager;
import javax.persistence.NoResultException;

public class UserDAO extends GenericDAO<User> {
    public UserDAO() { super(User.class); }

    public User findByEmail(String email) {
        EntityManager em = JPAUtil.getEntityManager();
        try {
            return em.createQuery("SELECT u FROM User u WHERE u.email = :email", User.class)
                     .setParameter("email", email).getSingleResult();
        } catch (NoResultException e) { return null; }
        finally { em.close(); }
    }
}
