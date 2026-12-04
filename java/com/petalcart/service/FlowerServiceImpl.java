package com.petalcart.service;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.petalcart.dto.CartItemsDTO;
import com.petalcart.dto.FlowerDetailsDTO;
import com.petalcart.repository.FlowerRepository;

@Service
public class FlowerServiceImpl implements FlowerService{
	@Autowired
	private FlowerRepository flowerRepo;

	public List<FlowerDetailsDTO> getFlowerDetails(){	
		return flowerRepo.getAllFlowerDetails();
	}

	@Override
	public List<CartItemsDTO> getFlowerDetailsById(Long id) {
		return flowerRepo.getAllFlowerDetailsById(id);
	}
	
	
}
