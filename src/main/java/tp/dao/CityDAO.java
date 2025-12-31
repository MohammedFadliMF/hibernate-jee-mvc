package tp.dao;

import java.time.LocalDateTime;
import java.util.HashSet;
import java.util.Set;

import org.hibernate.Session;
import org.hibernate.Transaction;
import org.hibernate.query.MutationQuery;
import org.hibernate.query.NativeQuery;
import org.hibernate.query.SelectionQuery;

import tp.domain.City;
import tp.domain.Country;

public class CityDAO {
	private Session session;
	
	public CityDAO(Session session) {
		this.session=session;
	}
	
	public Set<City> get(){
		Transaction tx = null;
		Set<City> cities= new HashSet<>();
		
		try {
			tx=session.beginTransaction();
			String sql="select * from city";
			SelectionQuery<City> query=session.createNativeQuery(sql,City.class);
			
			cities.addAll(query.list());
			
			tx.commit(); 
			
		}catch (Exception e){
			if (tx != null) tx.rollback();
			e.printStackTrace();
		}finally {
			//session.close();
		}
		return cities;
	}
	
	public City get(int city_id) {
		Transaction tx=null;
		City city=new City();
		
		try {
			tx=session.beginTransaction();
			String sql="select * from city where city_id=?";
			
			NativeQuery<City> query=session.createNativeQuery(sql,City.class);
			query.setParameter(1, city_id);
			city= query.getSingleResult();
			
			tx.commit();
		}catch(Exception e){
			if (tx != null) tx.rollback();
			e.printStackTrace();
		}finally {
			//session.close();
		}
		return city;
	}
	
	public boolean add(String CityName,int country_id) {
		Transaction tx=null;
		
		try {
			tx=session.beginTransaction();
			
			String sql="select * from country where country_id=?";
			
			NativeQuery<Country> query=session.createNativeQuery(sql,Country.class);
			query.setParameter(1, country_id);
			
			Country country= query.getSingleResult();
			
			City city=new City();
			city.setCity(CityName);
			city.setLastUpdate(LocalDateTime.now());
			city.setCountry(country);
			
			country.addCity(city);
			
			session.persist(city);
			tx.commit();
			return true;
		}catch(Exception e){
			if (tx != null) tx.rollback();
			e.printStackTrace();
			return false;
		}finally {
			//session.close();
		}
		
	}
	
	public boolean edit(int city_id,String city_name) {
		Transaction tx=null;
		
		try {
			tx=session.beginTransaction();
			
			String sql = "update city set city = ?, lastUpdate = ? where city_id = ?";
			MutationQuery q = session.createNativeMutationQuery(sql);
			q.setParameter(1, city_name);
			q.setParameter(2, LocalDateTime.now());
	        q.setParameter(3, city_id);
			int r = q.executeUpdate();
			tx.commit();
			return true;
			
		}catch(Exception e) {
			if (tx != null) tx.rollback();
			e.printStackTrace();
			return false;
		}finally {
			//session.close();
		}
	}
	
	public boolean delete(int city_id) {
		Transaction tx=null;
		try {
			tx=session.beginTransaction();
			
			String sql="Delete from city where city_id=?";
			MutationQuery q=session.createNativeMutationQuery(sql);
			q.setParameter(1, city_id);
			
			int r=q.executeUpdate();
			tx.commit();
			return true;
		}catch(Exception e) {
			if (tx != null) tx.rollback();
			e.printStackTrace();
			return false;
		}finally {
			//session.close();
		}
	}
	
}
