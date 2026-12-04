
package com.petalcart.controller;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import com.petalcart.entity.Admin;
import com.petalcart.repository.AdminRepository;

import jakarta.servlet.http.HttpSession;

@Controller
public class AdminController {

    @Autowired
    private AdminRepository adminRepository;

    // Display admin login page
    @GetMapping("/admin/login")
    public String loginPage() {
        return "adminLogin";
    }

    // Check admin username and password
    @PostMapping("/admin/login")
    public String adminLogin(
            @RequestParam String username,
            @RequestParam String password,
            HttpSession session,
            RedirectAttributes redirectAttributes) {

        Admin admin = adminRepository.findByAdminNameAndPassword(
                username, password);

        if (admin != null) {

            session.setAttribute("loggedInAdmin", admin);

            return "redirect:/admin/dashboard";
        }

        redirectAttributes.addFlashAttribute(
                "error", "Invalid username or password.");

        return "redirect:/admin/login";
    }

    // Display admin dashboard
    @GetMapping("/admin/dashboard")
    public String dashboard(HttpSession session,
                            RedirectAttributes redirectAttributes) {

        if (session.getAttribute("loggedInAdmin") == null) {

            redirectAttributes.addFlashAttribute(
                    "error", "Please login first.");

            return "redirect:/admin/login";
        }

        return "adminDashboard";
    }

    // Admin logout
    @GetMapping("/admin/logout")
    public String logout(HttpSession session) {

        session.invalidate();

        return "redirect:/admin/login";
    }
}
