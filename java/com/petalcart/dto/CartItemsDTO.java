package com.petalcart.dto;

public class CartItemsDTO {
	private Long flowerId;
	private String flowerName;
	
	private Double pricePerG;
	
	private Long stockAvail;
	
	private Long quantity;
	
	private Double totalPrice;

	public CartItemsDTO(Long flowerId, String flowerName, Double pricePerG, Long stockAvail) {
		this.flowerId=flowerId;
		this.flowerName = flowerName;
		this.pricePerG = pricePerG;
		this.stockAvail = stockAvail;
		
		this.quantity=0L;
		this.totalPrice=0.0;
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
		calculateTotal();
	}

	public Long getStockAvail() {
		return stockAvail;
	}

	public void setStockAvail(Long stockAvail) {
		this.stockAvail = stockAvail;
	}

	public Long getQuantity() {
		return quantity;
	}
	
	public void setQuantity(Long quantity) {
		this.quantity = quantity;
		calculateTotal();
	}

	public void calculateTotal() {
	    if (pricePerG != null && quantity != null) {
	        totalPrice = (pricePerG * quantity) / 100.0;
	    } else {
	        totalPrice = 0.0;
	    }
	}

	public double getTotalPrice() {
	    return totalPrice == null ? 0.0: totalPrice;
	}
}
