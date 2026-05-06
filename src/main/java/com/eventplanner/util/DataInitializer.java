package com.eventplanner.util;

import com.eventplanner.model.Category;
import com.eventplanner.model.Event;
import com.eventplanner.model.User;
import org.mindrot.jbcrypt.BCrypt;

import javax.persistence.EntityManager;
import javax.persistence.TypedQuery;
import java.time.LocalDate;

public class DataInitializer {

    public static void initialize() {
        EntityManager em = JPAUtil.getEntityManager();
        try {
            em.getTransaction().begin();

            // Fix existing users with null email (migration from username login)
            em.createQuery(
                            "UPDATE User u SET u.email = 'admin@eventplanner.com' " +
                                    "WHERE u.role = :role AND u.email IS NULL")
                    .setParameter("role", User.Role.ADMIN)
                    .executeUpdate();

            // Check if admin already exists
            TypedQuery<Long> countQuery = em.createQuery(
                    "SELECT COUNT(u) FROM User u WHERE u.role = :role", Long.class);
            countQuery.setParameter("role", User.Role.ADMIN);
            long adminCount = countQuery.getSingleResult();

            if (adminCount == 0) {
                // Create default admin
                User admin = new User(
                        "admin",
                        BCrypt.hashpw("admin123", BCrypt.gensalt()),
                        "Administrateur Principal",
                        "admin@eventplanner.com",
                        User.Role.ADMIN
                );
                em.persist(admin);

                // Create sample categories
                Category catRestauration = new Category("Restauration", "Service traiteur et restauration");
                Category catAnimation = new Category("Animation", "DJ, musiciens et animateurs");
                Category catTechnique = new Category("Technique", "Photographes, vidéastes et son");
                Category catSecurite = new Category("Sécurité", "Agents de sécurité et accueil");
                Category catDecoration = new Category("Décoration", "Fleuristes et décorateurs");

                em.persist(catRestauration);
                em.persist(catAnimation);
                em.persist(catTechnique);
                em.persist(catSecurite);
                em.persist(catDecoration);
            }

            em.getTransaction().commit();
        } catch (Exception e) {
            if (em.getTransaction().isActive()) {
                em.getTransaction().rollback();
            }
            e.printStackTrace();
        } finally {
            em.close();
        }
    }
}