package com.dkbeauty.dao;

import com.dkbeauty.model.ServiceItem;
import com.dkbeauty.util.JPAUtil;

import javax.persistence.EntityManager;
import java.util.List;

public class ServiceDAO extends GenericDAO<ServiceItem> {

    public ServiceDAO() {
        super(ServiceItem.class);
    }

    /**
     * Récupère un service par son ID
     * @param id ID du service
     * @return ServiceItem ou null si non trouvé
     */
    @Override
    public ServiceItem find(Long id) {
        EntityManager em = JPAUtil.getEntityManager();
        try {
            return em.find(ServiceItem.class, id);
        } finally {
            em.close();
        }
    }

    /**
     * Récupère tous les services disponibles
     * @return liste de ServiceItem
     */
    @Override
    public List<ServiceItem> findAll() {
        EntityManager em = JPAUtil.getEntityManager();
        try {
            return em.createQuery("SELECT s FROM ServiceItem s", ServiceItem.class).getResultList();
        } finally {
            em.close();
        }
    }
}
