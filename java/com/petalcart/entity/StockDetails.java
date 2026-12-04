package com.petalcart.entity;

import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.GeneratedValue;
import jakarta.persistence.GenerationType;
import jakarta.persistence.Id;
import jakarta.persistence.Table;

@Entity
@Table(name="stock_details")
public class StockDetails {
	@Id
	@GeneratedValue(strategy = GenerationType.IDENTITY)
	@Column(name="stock_id")
	private Long stockId;
	
	@Column(name="flower_id")
	private Long flowerId;
	
	@Column(name="stock_avail")
	private Long stockAvail;

	public StockDetails() {
	}

	public Long getStockId() {
		return stockId;
	}

	public void setStockId(Long stockId) {
		this.stockId = stockId;
	}

	public Long getFlowerId() {
		return flowerId;
	}

	public void setFlowerId(Long flowerId) {
		this.flowerId = flowerId;
	}

	public Long getStockAvail() {
		return stockAvail;
	}

	public void setStockAvail(Long stockAvail) {
		this.stockAvail = stockAvail;
	}
}
