package tp.domain;


import java.time.LocalDateTime;

import jakarta.persistence.Entity;
import jakarta.persistence.FetchType;
import jakarta.persistence.GeneratedValue;
import jakarta.persistence.GenerationType;
import jakarta.persistence.Id;
import jakarta.persistence.JoinColumn;
import jakarta.persistence.ManyToOne;

@Entity
public class City {
	@Id
	@GeneratedValue(strategy=GenerationType.IDENTITY)
	private int city_id;
	private String city;
	private LocalDateTime lastUpdate;
	
	@ManyToOne(fetch = FetchType.LAZY) 
	@JoinColumn(name = "country_id")
	private Country country;
	
	
	public City() {}

	public City(int city_id, String city, LocalDateTime lastUpdate, Country country) {
		super();
		this.city_id = city_id;
		this.city = city;
		this.lastUpdate = lastUpdate;
		this.country = country;
	}

	public int getCity_id() {
		return city_id;
	}

	public void setCity_id(int city_id) {
		this.city_id = city_id;
	}

	public String getCity() {
		return city;
	}

	public void setCity(String city) {
		this.city = city;
	}

	public LocalDateTime getLastUpdate() {
		return lastUpdate;
	}

	public void setLastUpdate(LocalDateTime lastUpdate) {
		this.lastUpdate = lastUpdate;
	}

	public Country getCountry() {
		return country;
	}

	public void setCountry(Country country) {
		this.country = country;
	}
	
	
}
