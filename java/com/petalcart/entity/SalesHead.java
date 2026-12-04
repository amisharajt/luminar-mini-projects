package com.petalcart.entity;

import java.sql.Date;

import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.GeneratedValue;
import jakarta.persistence.GenerationType;
import jakarta.persistence.Id;
import jakarta.persistence.Table;

@Entity
@Table(name="sales_head")
public class SalesHead {
	@Id
	@GeneratedValue(strategy = GenerationType.AUTO)
	@Column(name="sales_id")
	private Long salesId;
	
	@Column(name="customer_id")
	private Long custId;
	
	@Column(name="bill_no")
	private int billNo;
	
	@Column(name="sales_date")
	private Date salesDate;

	@Column(name="sales_total")
	private double salesTotal;
	
	public SalesHead() {
	}

	public Long getSalesId() {
		return salesId;
	}

	public void setSalesId(Long salesId) {
		this.salesId = salesId;
	}

	public Long getCustId() {
		return custId;
	}

	public void setCustId(Long custId) {
		this.custId = custId;
	}

	public int getBillNo() {
		return billNo;
	}

	public void setBillNo(int billNo) {
		this.billNo = billNo;
	}

	public Date getSalesDate() {
		return salesDate;
	}

	public void setSalesDate(Date salesDate) {
		this.salesDate = salesDate;
	}

	public double getSalesTotal() {
		return salesTotal;
	}

	public void setSalesTotal(double salesTotal) {
		this.salesTotal = salesTotal;
	}
}
