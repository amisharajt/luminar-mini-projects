package com.petalcart.service;

import java.util.List;

import com.petalcart.dto.CartItemsDTO;
import com.petalcart.dto.FlowerDetailsDTO;

public interface FlowerService {
	public List<FlowerDetailsDTO> getFlowerDetails();
	
	public List<CartItemsDTO> getFlowerDetailsById(Long id);
}
