package com.eventplanner.servlet;

import com.eventplanner.util.DataInitializer;
import com.eventplanner.util.JPAUtil;

import javax.servlet.ServletContextEvent;
import javax.servlet.ServletContextListener;
import javax.servlet.annotation.WebListener;

@WebListener
public class AppContextListener implements ServletContextListener {

    @Override
    public void contextInitialized(ServletContextEvent sce) {
        System.out.println("=== Event Planner - Initialisation ===");
        // Force EntityManagerFactory creation
        JPAUtil.getEntityManager().close();
        // Seed initial data
        DataInitializer.initialize();
        System.out.println("=== Base de données initialisée ===");
    }

    @Override
    public void contextDestroyed(ServletContextEvent sce) {
        JPAUtil.close();
        System.out.println("=== Event Planner - Arrêt ===");
    }
}
