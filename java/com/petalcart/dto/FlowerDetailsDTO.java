package com.petalcart.dto;

public class FlowerDetailsDTO {
	
	private Long flowerId;
	
	private String flowerName;
	
	private Double pricePerG;
	
	private Long stockAvail;
	
	public FlowerDetailsDTO(Long flowerId, String flowerName, Double pricePerG, Long stockAvail) {
		this.flowerId = flowerId;
		this.flowerName = flowerName;
		this.pricePerG = pricePerG;
		this.stockAvail = stockAvail;
	}

	public Long getFlowerId() {
		return flowerId;
	}

	public void setFlowerId(Long flowerId) {
		this.flowerId = flowerId;
	}

	public String getFlowerName() {
		return flowerName;
	}

	public void setFlowerName(String flowerName) {
		this.flowerName = flowerName;
	}

	public Double getPricePerG() {
		return pricePerG;
	}

	public void setPricePerG(Double pricePerG) {
		this.pricePerG = pricePerG;
	}

	public Long getStockAvail() {
		return stockAvail;
	}

	public void setStockAvail(Long stockAvail) {
		this.stockAvail = stockAvail;
	}
}
