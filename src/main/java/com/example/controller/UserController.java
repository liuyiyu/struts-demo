package com.example.controller;

import com.example.model.User;
import com.example.service.UserService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.validation.BindingResult;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

// Removed javax.validation.Valid import - we'll handle validation manually
import java.util.List;

/**
 * User controller class that handles all user-related operations
 */
@Controller
@RequestMapping("/user")
public class UserController {
    
    @Autowired
    private UserService userService;
    
    /**
     * List all users
     */
    @RequestMapping(value = "/list", method = RequestMethod.GET)
    public String list(Model model) {
        try {
            List<User> users = userService.getAllUsers();
            model.addAttribute("users", users);
            return "user-list";
        } catch (Exception e) {
            model.addAttribute("errorMessage", "Error loading users: " + e.getMessage());
            return "user-list";
        }
    }
    
    /**
     * Show the user form for creating a new user
     */
    @RequestMapping(value = "/form", method = RequestMethod.GET)
    public String showForm(@RequestParam(value = "userId", required = false) Long userId, Model model) {
        try {
            User user;
            if (userId != null) {
                user = userService.getUserById(userId);
                if (user == null) {
                    model.addAttribute("errorMessage", "User not found with ID: " + userId);
                    return "user-form";
                }
            } else {
                user = new User();
            }
            model.addAttribute("user", user);
            return "user-form";
        } catch (Exception e) {
            model.addAttribute("errorMessage", "Error loading user form: " + e.getMessage());
            return "user-form";
        }
    }
    
    /**
     * Edit an existing user
     */
    @RequestMapping(value = "/edit/{userId}", method = RequestMethod.GET)
    public String edit(@PathVariable Long userId, Model model) {
        try {
            User user = userService.getUserById(userId);
            if (user == null) {
                model.addAttribute("errorMessage", "User not found with ID: " + userId);
                return "redirect:/user/list";
            }
            model.addAttribute("user", user);
            return "user-form";
        } catch (Exception e) {
            model.addAttribute("errorMessage", "Error editing user: " + e.getMessage());
            return "redirect:/user/list";
        }
    }
    
    /**
     * Save a user (create or update)
     */
    @RequestMapping(value = "/save", method = RequestMethod.POST)
    public String save(@ModelAttribute("user") User user, BindingResult bindingResult, 
                      Model model, RedirectAttributes redirectAttributes) {
        // Validate the user data
        if (!validateUser(user, bindingResult)) {
            return "user-form";
        }
        
        try {
            userService.save(user);
            if (user.getId() == null) {
                redirectAttributes.addFlashAttribute("successMessage", "User created successfully!");
            } else {
                redirectAttributes.addFlashAttribute("successMessage", "User updated successfully!");
            }
            return "redirect:/user/list";
        } catch (Exception e) {
            model.addAttribute("errorMessage", "Error saving user: " + e.getMessage());
            return "user-form";
        }
    }
    
    /**
     * Delete a user
     */
    @RequestMapping(value = "/delete/{userId}", method = RequestMethod.POST)
    public String delete(@PathVariable Long userId, RedirectAttributes redirectAttributes) {
        try {
            userService.deleteUser(userId);
            redirectAttributes.addFlashAttribute("successMessage", "User deleted successfully!");
        } catch (Exception e) {
            redirectAttributes.addFlashAttribute("errorMessage", "Error deleting user: " + e.getMessage());
        }
        return "redirect:/user/list";
    }
    
    /**
     * Validate user data
     */
    private boolean validateUser(User user, BindingResult bindingResult) {
        boolean isValid = true;
        
        if (user.getFirstName() == null || user.getFirstName().trim().isEmpty()) {
            bindingResult.rejectValue("firstName", "error.firstName", "First name is required");
            isValid = false;
        }
        
        if (user.getLastName() == null || user.getLastName().trim().isEmpty()) {
            bindingResult.rejectValue("lastName", "error.lastName", "Last name is required");
            isValid = false;
        }
        
        if (user.getEmail() == null || user.getEmail().trim().isEmpty()) {
            bindingResult.rejectValue("email", "error.email", "Email is required");
            isValid = false;
        } else if (!isValidEmail(user.getEmail())) {
            bindingResult.rejectValue("email", "error.email", "Please enter a valid email address");
            isValid = false;
        }
        
        return isValid;
    }
    
    /**
     * Simple email validation
     */
    private boolean isValidEmail(String email) {
        return email != null && email.matches("^[A-Za-z0-9+_.-]+@(.+)$");
    }
}