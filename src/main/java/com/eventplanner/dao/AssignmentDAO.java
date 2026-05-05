package com.eventplanner.dao;

import com.eventplanner.model.Assignment;
import com.eventplanner.util.JPAUtil;

import javax.persistence.EntityManager;
import javax.persistence.TypedQuery;
import java.util.List;

public class AssignmentDAO {

    public Assignment findById(Long id) {
        EntityManager em = JPAUtil.getEntityManager();
        try {
            return em.find(Assignment.class, id);
        } finally {
            em.close();
        }
    }

    public List<Assignment> findByEmployeeId(Long employeeId) {
        EntityManager em = JPAUtil.getEntityManager();
        try {
            TypedQuery<Assignment> q = em.createQuery(
                "SELECT a FROM Assignment a JOIN FETCH a.event JOIN FETCH a.employee " +
                "WHERE a.employee.id = :empId ORDER BY a.startDate", Assignment.class);
            q.setParameter("empId", employeeId);
            return q.getResultList();
        } finally {
            em.close();
        }
    }

    public List<Assignment> findByEventId(Long eventId) {
        EntityManager em = JPAUtil.getEntityManager();
        try {
            TypedQuery<Assignment> q = em.createQuery(
                "SELECT a FROM Assignment a JOIN FETCH a.employee e LEFT JOIN FETCH e.category " +
                "WHERE a.event.id = :eventId ORDER BY e.fullName", Assignment.class);
            q.setParameter("eventId", eventId);
            return q.getResultList();
        } finally {
            em.close();
        }
    }

    public List<Assignment> findAll() {
        EntityManager em = JPAUtil.getEntityManager();
        try {
            return em.createQuery(
                "SELECT DISTINCT a FROM Assignment a JOIN FETCH a.employee e LEFT JOIN FETCH e.category JOIN FETCH a.event ORDER BY a.event.startDate", Assignment.class)
                .getResultList();
        } finally {
            em.close();
        }
    }

    public boolean assignmentExists(Long employeeId, Long eventId) {
        EntityManager em = JPAUtil.getEntityManager();
        try {
            Long count = em.createQuery(
                "SELECT COUNT(a) FROM Assignment a WHERE a.employee.id = :empId AND a.event.id = :eventId", Long.class)
                .setParameter("empId", employeeId)
                .setParameter("eventId", eventId)
                .getSingleResult();
            return count > 0;
        } finally {
            em.close();
        }
    }

    public void save(Assignment assignment) {
        EntityManager em = JPAUtil.getEntityManager();
        try {
            em.getTransaction().begin();
            em.persist(assignment);
            em.getTransaction().commit();
        } catch (Exception e) {
            if (em.getTransaction().isActive()) em.getTransaction().rollback();
            throw e;
        } finally {
            em.close();
        }
    }

    public void delete(Long id) {
        EntityManager em = JPAUtil.getEntityManager();
        try {
            em.getTransaction().begin();
            Assignment a = em.find(Assignment.class, id);
            if (a != null) em.remove(a);
            em.getTransaction().commit();
        } catch (Exception e) {
            if (em.getTransaction().isActive()) em.getTransaction().rollback();
            throw e;
        } finally {
            em.close();
        }
    }
}
