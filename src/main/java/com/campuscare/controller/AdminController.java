package com.campuscare.controller;

import com.campuscare.entity.User;
import com.campuscare.service.ComplaintService;
import jakarta.servlet.http.HttpSession;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;

@Controller
public class AdminController {

    @Autowired
    private ComplaintService complaintService;

    @GetMapping("/admin/dashboard")
    public String adminDashboard(HttpSession session, Model model) {

        User user = (User) session.getAttribute("loggedInUser");

        if (user == null || !"ADMIN".equals(user.getRole())) {
            return "redirect:/login";
        }

        model.addAttribute("complaints",
                complaintService.getAllComplaints());

        return "admin-dashboard";
    }

    @PostMapping("/admin/complaint/update")
    public String updateComplaintStatus(
            @RequestParam("complaintId") Long complaintId,
            @RequestParam("status") String status,
            HttpSession session) {

        User user = (User) session.getAttribute("loggedInUser");

        if (user == null || !"ADMIN".equals(user.getRole())) {
            return "redirect:/login";
        }

        complaintService.updateStatus(complaintId, status);

        return "redirect:/admin/dashboard";
    }
}