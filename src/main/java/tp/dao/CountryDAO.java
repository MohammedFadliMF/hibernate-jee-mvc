package tp.dao;

import java.time.LocalDateTime;
import java.util.HashSet;
import java.util.Iterator;
import java.util.Set;

import org.hibernate.Session;
import org.hibernate.Transaction;
import org.hibernate.query.MutationQuery;
import org.hibernate.query.SelectionQuery;

import tp.domain.Country;

public class CountryDAO {
	private Session session;
	
	public CountryDAO(Session session) {
		this.session=session;
		}

	public Set<Country> get(){
		Transaction tx = null;
		Set<Country> countries = new HashSet<>();
		
		
		try {
			tx = session.beginTransaction();
			
			SelectionQuery<Country> query = session.createSelectionQuery("from Country", Country.class);
		
			countries.addAll(query.list());		
			
			tx.commit();
			} catch (Exception e) {
				if (tx != null) tx.rollback();
		        e.printStackTrace();
			}finally {
				// session.close();
			}
			return countries;
		
	}
	
	public Country get(int country_id) {
	    Transaction tx = null;
	    Country country = null;

	    try {
	        tx = session.beginTransaction();

	        country = session.createSelectionQuery(
	                "from Country c where c.country_id = :id", Country.class)
	                .setParameter("id", country_id)
	                .uniqueResult();

	        tx.commit();
	    } catch (Exception e) {
	        if (tx != null) tx.rollback();
	        e.printStackTrace();
	    } finally {
	    	//session.close();
	    }

	    return country;
	}
	
	public boolean add(String countryName) {
	    Transaction tx = null;
	    try {
	        tx = session.beginTransaction();
	        Country country=new Country();
	        country.setCountry(countryName);
	        country.setLastUpdate(LocalDateTime.now());

	        session.persist(country); 

	        tx.commit();
	        return true;
	    } catch (Exception e) {
	        if (tx != null) tx.rollback();
	        e.printStackTrace();
	        return false;
	    } finally {
	    	//session.close();
	    }
	}
	
	public boolean edit(int country_id, String countryName) {
	    Transaction tx = null;

	    try {
	        tx = session.beginTransaction();

	        String hql = "from Country where country_id =:id";
	        SelectionQuery<Country> query = session.createSelectionQuery(hql, Country.class);
	        query.setParameter("id", country_id);
	        
	        Country country = query.getSingleResult();
	        
	        country.setCountry(countryName);
	        country.setLastUpdate(LocalDateTime.now());
	        
	        session.merge(country);
	        
	        tx.commit();
	        return  true;
	    } catch (Exception e) {
	        if (tx != null) tx.rollback();
	        e.printStackTrace();
	        return false;
	    } finally {
	    	//session.close();
	    }
	}
	
	public boolean delete(int country_id) {
	    Transaction tx = null;

	    try {
	        tx = session.beginTransaction();

	        String hql ="DELETE FROM Country WHERE country_id=:id";
	        MutationQuery query = session.createMutationQuery(hql);
	        query.setParameter("id", country_id);
	        int r = query.executeUpdate();
	        tx.commit();
	        return true;
	    } catch (Exception e) {
	        if (tx != null) tx.rollback();
	        e.printStackTrace();
	        return false;
	    } finally {
	    	//session.close();
	    }
	}
	



}
