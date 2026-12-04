package com.petalcart.entity;

import java.sql.Date;

import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.GeneratedValue;
import jakarta.persistence.GenerationType;
import jakarta.persistence.Id;
import jakarta.persistence.Table;

@Entity
@Table(name="flower_stock_history")
public class FlowerStockHistory {
	@Id
	@GeneratedValue(strategy = GenerationType.IDENTITY)
	@Column(name="stock_history_id")
	private Long stockHistoryId;
	
	@Column(name="flower_id")
	private  Long flowerId;
	
	@Column(name="stock_date")
	private Date stockDate;
	
	@Column(name="stock_per_date")
	private double stockPerDate;

	public FlowerStockHistory() {
	}

	public Long getStockHistoryId() {
		return stockHistoryId;
	}

	public void setStockHistoryId(Long stockHistoryId) {
		this.stockHistoryId = stockHistoryId;
	}

	public Long getFlowerId() {
		return flowerId;
	}

	public void setFlowerId(Long flowerId) {
		this.flowerId = flowerId;
	}

	public Date getStockDate() {
		return stockDate;
	}

	public void setStockDate(Date stockDate) {
		this.stockDate = stockDate;
	}

	public double getStockPerDate() {
		return stockPerDate;
	}

	public void setStockPerDate(double stockPerDate) {
		this.stockPerDate = stockPerDate;
	}
}
