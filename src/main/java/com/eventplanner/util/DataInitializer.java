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

                // Create sample employees
                User emp1 = new User("Emna", BCrypt.hashpw("Emna123", BCrypt.gensalt()),
                        "Emna Abdelkefi ", "Emna.Abdelkefi@email.com", User.Role.EMPLOYEE);
                emp1.setCategory(catTechnique);

                User emp2 = new User("Mohamed", BCrypt.hashpw("Med123", BCrypt.gensalt()),
                        "Mohamed Lahyeni", "Mohamed.Lahyeni@email.com", User.Role.EMPLOYEE);
                emp2.setCategory(catAnimation);

                User emp3 = new User("Farah", BCrypt.hashpw("Farah123", BCrypt.gensalt()),
                        "Farah Meselmeni", "Farah.Meselmeni@email.com", User.Role.EMPLOYEE);
                emp3.setCategory(catRestauration);

                em.persist(emp1);
                em.persist(emp2);
                em.persist(emp3);

                // Create sample events
                Event event1 = new Event(
                        "Foire Internationale de Sfax",
                        "Le grand rendez-vous économique et commercial de la région.",
                        LocalDate.of(2025, 6, 15),
                        LocalDate.of(2025, 6, 15),
                        "Parc des Expositions du Nouveau Sfax"
                );

                Event event2 = new Event(
                        "Festival International de Musique de Sfax",
                        "Soirées musicales sous les étoiles dans le cadre historique de la Médina.",
                        LocalDate.of(2025, 7, 20),
                        LocalDate.of(2025, 7, 20),
                        "Théâtre de Plein Air de Sidi Mansour"
                );

                Event event3 = new Event(
                        "Soirée Fin d'Année IIT",
                        "Cérémonie de remise des diplômes et soirée festive",
                        LocalDate.of(2025, 6, 30),
                        LocalDate.of(2025, 6, 30),
                        "IIT , Sfax"
                );

                em.persist(event1);
                em.persist(event2);
                em.persist(event3);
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