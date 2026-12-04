package com.petalcart.service;

import java.util.List;

import com.petalcart.dto.CartItemsDTO;

public interface CheckoutService {
	public Long placeOrder(String name, String phone,
            String address, String paymentMode, List<CartItemsDTO> cartItems);
}
