
package com.petalcart.controller;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import com.petalcart.dto.CartItemsDTO;
import com.petalcart.service.CheckoutService;

import jakarta.servlet.http.HttpSession;

@Controller
public class CheckoutController {

    @Autowired
    private CheckoutService checkoutService;

    // Step 1: Receive customer details from checkout page
    @PostMapping("/placeOrder")
    public String placeOrder(
            @RequestParam String name,
            @RequestParam String phone,
            @RequestParam String address,
            HttpSession session,
            RedirectAttributes redirectAttributes) {

        List<CartItemsDTO> cartItems =
                (List<CartItemsDTO>) session.getAttribute("cartItems");

        if (cartItems == null || cartItems.isEmpty()) {
            redirectAttributes.addFlashAttribute(
                    "error", "Your cart is empty.");
            return "redirect:/cart";
        }

        // Store customer details temporarily in session
        session.setAttribute("customerName", name);
        session.setAttribute("customerPhone", phone);
        session.setAttribute("customerAddress", address);

        return "redirect:/payment";
    }


    // Step 2: Display payment page
    @GetMapping("/payment")
    public String payment(
            HttpSession session,
            Model model,
            RedirectAttributes redirectAttributes) {

        List<CartItemsDTO> cartItems =
                (List<CartItemsDTO>) session.getAttribute("cartItems");

        String name = (String) session.getAttribute("customerName");

        if (cartItems == null || cartItems.isEmpty() || name == null) {
            redirectAttributes.addFlashAttribute(
                    "error", "Please complete checkout first.");
            return "redirect:/cart";
        }

        // Calculate grand total using existing DTO calculation
        double grandTotal = 0;

        for (CartItemsDTO item : cartItems) {
            item.calculateTotal();
            grandTotal += item.getTotalPrice();
        }

        model.addAttribute("grandTotal", grandTotal);

        return "payment";
    }


    // Step 3: Process selected payment mode and save order
    @PostMapping("/confirmPayment")
    public String confirmPayment(
            @RequestParam String paymentMode,
            HttpSession session,
            RedirectAttributes redirectAttributes) {

        List<CartItemsDTO> cartItems =
                (List<CartItemsDTO>) session.getAttribute("cartItems");

        String name = (String) session.getAttribute("customerName");
        String phone = (String) session.getAttribute("customerPhone");
        String address = (String) session.getAttribute("customerAddress");

        // Check whether checkout details are available
        if (cartItems == null || cartItems.isEmpty()
                || name == null || phone == null || address == null) {

            redirectAttributes.addFlashAttribute(
                    "error", "Your checkout session has expired.");

            return "redirect:/cart";
        }

        // Validate payment mode
        if (!paymentMode.equals("UPI")
                && !paymentMode.equals("Card")
                && !paymentMode.equals("Cash on Delivery")) {

            redirectAttributes.addFlashAttribute(
                    "error", "Please select a valid payment method.");

            return "redirect:/payment";
        }

        // Save customer, sales head, sales items and payment
        Long orderId = checkoutService.placeOrder(
                name, phone, address, paymentMode, cartItems);

        // Clear cart and temporary customer details
        session.removeAttribute("cartItems");
        session.removeAttribute("customerName");
        session.removeAttribute("customerPhone");
        session.removeAttribute("customerAddress");

        // Send confirmation details to success page
        redirectAttributes.addFlashAttribute("orderId", orderId);
        redirectAttributes.addFlashAttribute("paymentMode", paymentMode);

        return "redirect:/orderSuccess";
    }


    // Step 4: Display order confirmation page
    @GetMapping("/orderSuccess")
    public String orderSuccess() {

        return "orderSuccess";
    }

}
