package com.petalcart.entity;

import java.sql.Date;

import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.GeneratedValue;
import jakarta.persistence.GenerationType;
import jakarta.persistence.Id;
import jakarta.persistence.Table;

@Entity
@Table(name="flower_price_history")
public class FlowerPriceHistory {
	@Id
	@GeneratedValue(strategy = GenerationType.IDENTITY)
	@Column(name="price_history_id")
	private Long priceId;
	
	@Column(name="flower_id")
	private Long flowerId;
	
	@Column(name="price_per_100g")
	private Double pricePerG;
	
	@Column(name="price_date")
	private Date priceDate;
	
	public FlowerPriceHistory() {}

	public Long getPriceId() {
		return priceId;
	}

	public void setPriceId(Long priceId) {
		this.priceId = priceId;
	}

	public Long getFlowerId() {
		return flowerId;
	}

	public void setFlowerId(Long flowerId) {
		this.flowerId = flowerId;
	}

	public Double getPriceKg() {
		return pricePerG;
	}

	public void setPriceKg(Double pricePerG) {
		this.pricePerG = pricePerG;
	}

	public Date getPriceDate() {
		return priceDate;
	}

	public void setPriceDate(Date priceDate) {
		this.priceDate = priceDate;
	}	
}
