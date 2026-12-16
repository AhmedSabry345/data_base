package Entities;

import org.hibernate.SessionFactory;
import org.hibernate.cfg.Configuration;

public class HibernateUtil {

    private static final SessionFactory sessionFactory = buildSessionFactory();

    private static SessionFactory buildSessionFactory() {
        try {
            SessionFactory sf = new Configuration()
                    .configure("hibernate.cfg.xml")
                    .buildSessionFactory();

            // Tables are created by Hibernate first, then the data is seeded
            DataSeeder.seed(sf);

            return sf;
        } catch (Throwable ex) {
            System.err.println("Hibernate initialization failed: " + ex);
            throw new ExceptionInInitializerError(ex);
        }
    }

    public static SessionFactory getSessionFactory() {
        return sessionFactory;
    }

    public static void shutdown() {
        sessionFactory.close();
    }
}
