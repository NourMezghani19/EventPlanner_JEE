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
                User emp1 = new User("jean.dupont", BCrypt.hashpw("pass123", BCrypt.gensalt()),
                    "Jean Dupont", "jean.dupont@email.com", User.Role.EMPLOYEE);
                emp1.setCategory(catTechnique);

                User emp2 = new User("marie.martin", BCrypt.hashpw("pass123", BCrypt.gensalt()),
                    "Marie Martin", "marie.martin@email.com", User.Role.EMPLOYEE);
                emp2.setCategory(catAnimation);

                User emp3 = new User("paul.bernard", BCrypt.hashpw("pass123", BCrypt.gensalt()),
                    "Paul Bernard", "paul.bernard@email.com", User.Role.EMPLOYEE);
                emp3.setCategory(catRestauration);

                em.persist(emp1);
                em.persist(emp2);
                em.persist(emp3);

                // Create sample events
                Event event1 = new Event(
                    "Mariage de M. et Mme Dubois",
                    "Cérémonie de mariage avec réception et dîner de gala.",
                    LocalDate.of(2025, 6, 15),
                    LocalDate.of(2025, 6, 16),
                    "Château de Versailles, Paris"
                );

                Event event2 = new Event(
                    "Conférence Tech Innovation 2025",
                    "Conférence annuelle sur les nouvelles technologies et l'innovation digitale.",
                    LocalDate.of(2025, 7, 10),
                    LocalDate.of(2025, 7, 12),
                    "Palais des Congrès, Tunis"
                );

                Event event3 = new Event(
                    "Soirée Gala Entreprise XYZ",
                    "Soirée annuelle de remise des prix pour les employés.",
                    LocalDate.of(2025, 8, 20),
                    LocalDate.of(2025, 8, 20),
                    "Hôtel El Mouradi, Tunis"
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
