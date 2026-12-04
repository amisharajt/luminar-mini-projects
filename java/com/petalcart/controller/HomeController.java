package com.petalcart.controller;


import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;

import com.petalcart.service.FlowerService;

@Controller
public class HomeController {
	@Autowired
	FlowerService flowerService;
	
	@GetMapping("/")
	public String getFlowerDetails(Model model) {
		model.addAttribute("flowers", flowerService.getFlowerDetails());
		return "index";
	}
	/*
	 * @GetMapping("/sales/create") public String cart(@RequestParam("flowerId")
	 * Long id, Model model) { List<CartItemsDTO>
	 * cartItem=flowerService.getFlowerDetailsById(id);
	 * model.addAttribute("cartItems", cartItem); return "shoppingCart"; }
	 */
	
}
