package tp.dao;

import org.hibernate.Session;
import org.hibernate.SessionFactory;
import org.hibernate.cfg.Configuration;

public class DB {
	private static SessionFactory sessionFactory;

    static {
        try {
            // sessionFactory = new Configuration().configure().buildSessionFactory();
            
            Configuration cfg = new Configuration();

            cfg.addAnnotatedClass(tp.domain.City.class);
            cfg.addAnnotatedClass(tp.domain.Country.class);
            // ajoute ici toutes tes entités

            sessionFactory = cfg.buildSessionFactory();
            
        } catch (Throwable ex) {
            System.err.println("Échec de la création de sessionFactory : " + ex);
            throw new ExceptionInInitializerError(ex);
        }
    }

    public static Session getSession() {
    	if (sessionFactory != null) {
            return sessionFactory.openSession();
        }
        throw new RuntimeException("SessionFactory n'est pas initialisée");
    }
    
    public static void closeSessionFactory() {
        if (sessionFactory != null && !sessionFactory.isClosed()) {
            sessionFactory.close();
            System.out.println("SessionFactory fermée");
        }
    }
}
