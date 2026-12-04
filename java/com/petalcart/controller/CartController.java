
package com.petalcart.controller;

import java.util.ArrayList;
import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import com.petalcart.dto.CartItemsDTO;
import com.petalcart.service.FlowerService;

import jakarta.servlet.http.HttpSession;

@Controller
public class CartController {

	@Autowired
    private FlowerService flowerService;

	 // 1. Add flower to cart
    @GetMapping("/addToCart")
    public String addToCart(@RequestParam Long flowerId,
                            HttpSession session,
                            RedirectAttributes redirectAttributes) {

        // Retrieve selected flower details
        List<CartItemsDTO> flowerList =
                flowerService.getFlowerDetailsById(flowerId);

        // Check whether flower exists
        if (flowerList == null || flowerList.isEmpty()) {

            redirectAttributes.addFlashAttribute(
                    "error", "Flower not found.");

            return "redirect:/";
        }

        // Get the individual flower object
        CartItemsDTO flower = flowerList.get(0);

        // Check flower availability
        if (flower.getPricePerG() == null
                || flower.getStockAvail() == null
                || flower.getStockAvail() < 50) {

            redirectAttributes.addFlashAttribute(
                    "error", "Flower is unavailable or out of stock.");

            return "redirect:/";
           
        }

        // Retrieve existing cart from session
        List<CartItemsDTO> cartItems =
                (List<CartItemsDTO>) session.getAttribute("cartItems");

        // Create a new cart if it doesn't exist
        if (cartItems == null) {
            cartItems = new ArrayList<>();
        }

        // Check whether flower already exists in cart
        CartItemsDTO existingItem = cartItems.stream()
                .filter(item -> item.getFlowerId().equals(flowerId))
                .findFirst()
                .orElse(null);

        // Add flower only if it is not already in cart
        if (existingItem == null) {

            // Default quantity is 50 grams
            flower.setQuantity(50L);

            cartItems.add(flower);
        }

        // Save cart in session
        session.setAttribute("cartItems", cartItems);

        return "redirect:/cart";
    }



 // 2. Display shopping cart
    @GetMapping("/cart")
    public String displayCart(HttpSession session, Model model) {

        List<CartItemsDTO> cartItems =
                (List<CartItemsDTO>) session.getAttribute("cartItems");

        if (cartItems == null) {
            cartItems = new ArrayList<>();
        }

        double grandTotal = 0;

        for (CartItemsDTO item : cartItems) {

            item.calculateTotal();

            grandTotal += item.getTotalPrice();
        }

        model.addAttribute("cartItems", cartItems);
        model.addAttribute("grandTotal", grandTotal);

        return "shoppingCart";
    }


    // 3. Update cart quantity
    @PostMapping("/updateCart")
    public String updateCart(@RequestParam Long flowerId,
                             @RequestParam Long quantity,
                             HttpSession session,
                             RedirectAttributes redirectAttributes) {

        List<CartItemsDTO> cartItems =
                (List<CartItemsDTO>) session.getAttribute("cartItems");

        if (cartItems == null) {
            return "redirect:/cart";
        }

        // Find selected flower in cart
        CartItemsDTO item = cartItems.stream()
                .filter(i -> i.getFlowerId().equals(flowerId))
                .findFirst()
                .orElse(null);

        // Retrieve latest flower details from database
        List<CartItemsDTO> currentFlowerList =
                flowerService.getFlowerDetailsById(flowerId);

        if (item == null
                || currentFlowerList == null
                || currentFlowerList.isEmpty()) {

            redirectAttributes.addFlashAttribute(
                    "error", "Flower not found or unavailable.");

            return "redirect:/cart";
        }

        // Get individual flower object
        CartItemsDTO currentFlower = currentFlowerList.get(0);

        if (currentFlower.getStockAvail() == null
                || currentFlower.getPricePerG() == null) {

            redirectAttributes.addFlashAttribute(
                    "error", "Flower details are unavailable.");

            return "redirect:/cart";
        }

        // Validate quantity
        if (quantity == null
                || quantity < 50
                || quantity % 50 != 0
                || quantity > currentFlower.getStockAvail()) {

            redirectAttributes.addFlashAttribute(
                    "error", "Invalid quantity. Please check available stock.");

            return "redirect:/cart";
        }

        // Update price, stock and quantity
        item.setPricePerG(currentFlower.getPricePerG());
        item.setStockAvail(currentFlower.getStockAvail());
        item.setQuantity(quantity);

        // Save updated cart
        session.setAttribute("cartItems", cartItems);

        return "redirect:/cart";
    }


    // 4. Remove flower from cart
    @PostMapping("/removeFromCart")
    public String removeFromCart(@RequestParam Long flowerId,
                                 HttpSession session) {

        List<CartItemsDTO> cartItems =
                (List<CartItemsDTO>) session.getAttribute("cartItems");

        if (cartItems != null) {

            cartItems.removeIf(
                    item -> item.getFlowerId().equals(flowerId));

            session.setAttribute("cartItems", cartItems);
        }

        return "redirect:/cart";
    }
    
    @GetMapping("/checkout")
    public String checkout(HttpSession session, Model model,
                           RedirectAttributes redirectAttributes) {

        List<CartItemsDTO> cartItems =
                (List<CartItemsDTO>) session.getAttribute("cartItems");

        if (cartItems == null || cartItems.isEmpty()) {
            redirectAttributes.addFlashAttribute(
                    "error", "Your cart is empty.");
            return "redirect:/cart";
        }

        double grandTotal = 0;

        for (CartItemsDTO item : cartItems) {
            item.calculateTotal();
            grandTotal += item.getTotalPrice();
        }

        model.addAttribute("cartItems", cartItems);
        model.addAttribute("grandTotal", grandTotal);

        return "checkout";
    }
}
