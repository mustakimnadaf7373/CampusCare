package com.campuscare.service;

import com.campuscare.entity.User;
import com.campuscare.repository.UserRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.dao.DataAccessException;
import org.springframework.security.crypto.bcrypt.BCryptPasswordEncoder;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

@Service
public class AuthService {

    @Autowired
    private UserRepository userRepository;

    private final BCryptPasswordEncoder passwordEncoder =
            new BCryptPasswordEncoder();

    @Transactional
    public String register(User user, String password) {

        try {
            // Check empty fields
            if (user.getFullName() == null || user.getFullName().isBlank()
                    || user.getStudentId() == null || user.getStudentId().isBlank()
                    || user.getEmail() == null || user.getEmail().isBlank()
                    || user.getDepartment() == null || user.getDepartment().isBlank()
                    || password == null || password.isBlank()) {

                return "All fields are required.";
            }

            // Clean input
            user.setFullName(user.getFullName().trim());
            user.setStudentId(user.getStudentId().trim());
            user.setEmail(user.getEmail().trim().toLowerCase());
            user.setDepartment(user.getDepartment().trim());

            // Validate email
            if (!user.getEmail().matches("^[A-Za-z0-9+_.-]+@[A-Za-z0-9.-]+$")) {
                return "Please enter a valid email address.";
            }

            // Validate password
            if (password.length() < 8) {
                return "Password must contain at least 8 characters.";
            }

            // Check duplicate email
            if (userRepository.findByEmail(user.getEmail()) != null) {
                return "This email is already in use. Please enter a different email ID.";
            }

           // Check duplicate Student ID
            if (userRepository.findByStudentId(user.getStudentId()) != null) {
                return "This Student ID is already registered. Please enter a different Student ID.";
            }

            // Secure password
            user.setPasswordHash(passwordEncoder.encode(password));

            // Default role
            user.setRole("STUDENT");

            // Save student
            userRepository.save(user);

            return "Registration successful";

        } catch (DataAccessException e) {
            return "Unable to complete registration. Please check your details and try again.";
        } catch (Exception e) {
            return "Something went wrong. Please try again later.";
        }
    }

    public User login(String email, String password) {

        if (email == null || email.isBlank()
                || password == null || password.isBlank()) {
            return null;
        }

        User user = userRepository.findByEmail(email.trim().toLowerCase());

        if (user != null &&
                passwordEncoder.matches(password, user.getPasswordHash())) {
            return user;
        }

        return null;
    }
}