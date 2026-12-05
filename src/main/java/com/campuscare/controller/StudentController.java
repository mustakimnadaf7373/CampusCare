 package com.campuscare.controller;

import com.campuscare.entity.User;
import com.campuscare.entity.Complaint;
import com.campuscare.service.ComplaintService;
import jakarta.servlet.http.HttpSession;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

@Controller
public class StudentController {

    @Autowired
    private ComplaintService complaintService;

    @GetMapping("/student/dashboard")
    public String studentDashboard(HttpSession session, Model model) {

        User user = (User) session.getAttribute("loggedInUser");

        if (user == null || !"STUDENT".equals(user.getRole())) {
            return "redirect:/login";
        }

        model.addAttribute("complaints",
                complaintService.getStudentComplaints(user));

        return "student-dashboard";
    }

    @PostMapping("/student/complaint/submit")
    public String submitComplaint(
            @ModelAttribute Complaint complaint,
            HttpSession session) {

        User user = (User) session.getAttribute("loggedInUser");

        if (user == null || !"STUDENT".equals(user.getRole())) {
            return "redirect:/login";
        }

        complaintService.submitComplaint(complaint, user);

        return "redirect:/student/dashboard";
    }
}
