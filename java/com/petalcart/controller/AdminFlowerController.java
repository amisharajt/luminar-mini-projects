
package com.petalcart.controller;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import com.petalcart.service.AdminFlowerService;

import jakarta.servlet.http.HttpSession;

@Controller
public class AdminFlowerController {

    @Autowired
    private AdminFlowerService adminFlowerService;


    // Check whether admin is logged in
    private boolean isAdminLoggedIn(HttpSession session) {

        return session.getAttribute("loggedInAdmin") != null;
    }


    // Display add flower page
    @GetMapping("/admin/addFlower")
    public String addFlowerPage(HttpSession session) {

        if (!isAdminLoggedIn(session)) {
            return "redirect:/admin/login";
        }

        return "addFlower";
    }


    // Save new flower, initial price and initial stock
    @PostMapping("/admin/saveFlower")
    public String saveFlower(
            @RequestParam String flowerName,
            @RequestParam double price,
            @RequestParam Long initialStock,
            HttpSession session,
            RedirectAttributes redirectAttributes) {

        if (!isAdminLoggedIn(session)) {
            return "redirect:/admin/login";
        }

        if (flowerName.trim().isEmpty()
                || price <= 0
                || initialStock < 0) {

            redirectAttributes.addFlashAttribute(
                    "error", "Please enter valid flower details.");

            return "redirect:/admin/addFlower";
        }

        adminFlowerService.addFlower(
                flowerName, price, initialStock);

        redirectAttributes.addFlashAttribute(
                "message", "Flower added successfully!");

        return "redirect:/admin/dashboard";
    }


    // Display all flowers
    @GetMapping("/admin/viewFlowers")
    public String viewFlowers(
            HttpSession session, Model model) {

        if (!isAdminLoggedIn(session)) {
            return "redirect:/admin/login";
        }

        model.addAttribute(
                "flowers", adminFlowerService.getAllFlowers());

        return "adminFlowers";
    }


    // Display update price page
    @GetMapping("/admin/updatePrice")
    public String updatePricePage(
            HttpSession session, Model model) {

        if (!isAdminLoggedIn(session)) {
            return "redirect:/admin/login";
        }

        model.addAttribute(
                "flowers", adminFlowerService.getAllFlowers());

        return "updatePrice";
    }


    // Save new price
    @PostMapping("/admin/savePrice")
    public String savePrice(
            @RequestParam Long flowerId,
            @RequestParam double price,
            HttpSession session,
            RedirectAttributes redirectAttributes) {

        if (!isAdminLoggedIn(session)) {
            return "redirect:/admin/login";
        }

        if (price <= 0) {
            redirectAttributes.addFlashAttribute(
                    "error", "Price must be greater than zero.");

            return "redirect:/admin/updatePrice";
        }

        adminFlowerService.updatePrice(flowerId, price);

        redirectAttributes.addFlashAttribute(
                "message", "Flower price updated successfully!");

        return "redirect:/admin/viewFlowers";
    }


    // Display add stock page
    @GetMapping("/admin/updateStock")
    public String updateStockPage(
            HttpSession session, Model model) {

        if (!isAdminLoggedIn(session)) {
            return "redirect:/admin/login";
        }

        model.addAttribute(
                "flowers", adminFlowerService.getAllFlowers());

        return "updateStock";
    }


    // Add stock and save stock history
    @PostMapping("/admin/saveStock")
    public String saveStock(
            @RequestParam Long flowerId,
            @RequestParam Long quantity,
            HttpSession session,
            RedirectAttributes redirectAttributes) {

        if (!isAdminLoggedIn(session)) {
            return "redirect:/admin/login";
        }

        if (quantity <= 0) {
            redirectAttributes.addFlashAttribute(
                    "error", "Stock quantity must be greater than zero.");

            return "redirect:/admin/updateStock";
        }

        adminFlowerService.addStock(flowerId, quantity);

        redirectAttributes.addFlashAttribute(
                "message", "Stock updated successfully!");

        return "redirect:/admin/viewFlowers";
    }

}
