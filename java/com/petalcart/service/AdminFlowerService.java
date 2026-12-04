package com.petalcart.service;

import java.util.List;

import com.petalcart.entity.Flower;

public interface AdminFlowerService {
	
	public void addFlower(String flowerName, double price, Long initialStock);

	public void updatePrice(Long flowerId, double newPrice);

	public void addStock(Long flowerId, Long quantity);

	public List<Flower> getAllFlowers();
}
