package com.example.controller;

import com.example.model.User;
import com.example.service.UserService;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.validation.BindingResult;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import java.util.List;

/**
 * User controller that handles all user-related operations
 * Replaces com.example.action.UserAction
 */
@Controller
public class UserController {

    private final UserService userService;

    public UserController(UserService userService) {
        this.userService = userService;
    }

    /**
     * List all users
     */
    @RequestMapping(value = "/users", method = RequestMethod.GET)
    public String listUsers(Model model) {
        List<User> users = userService.getAllUsers();
        model.addAttribute("users", users);
        return "user-list";
    }

    /**
     * Show the user form for creating a new user
     */
    @RequestMapping(value = "/users/new", method = RequestMethod.GET)
    public String showNewUserForm(Model model) {
        model.addAttribute("user", new User());
        return "user-form";
    }

    /**
     * Show the user form for editing an existing user
     */
    @RequestMapping(value = "/users/{id}/edit", method = RequestMethod.GET)
    public String showEditUserForm(@PathVariable Long id, Model model, RedirectAttributes redirectAttributes) {
        User user = userService.getUserById(id);
        if (user == null) {
            redirectAttributes.addFlashAttribute("error", "User not found with ID: " + id);
            return "redirect:/users";
        }
        model.addAttribute("user", user);
        return "user-form";
    }

    /**
     * Save a user (create or update)
     */
    @RequestMapping(value = "/users", method = RequestMethod.POST)
    public String saveUser(@ModelAttribute("user") User user, BindingResult bindingResult, 
                          Model model, RedirectAttributes redirectAttributes) {
        
        // Validate the user data
        if (!validateUser(user, bindingResult)) {
            return "user-form";
        }
        
        try {
            userService.save(user);
            String message = (user.getId() == null) ? 
                "User created successfully!" : "User updated successfully!";
            redirectAttributes.addFlashAttribute("message", message);
        } catch (Exception e) {
            model.addAttribute("error", "Error saving user: " + e.getMessage());
            return "user-form";
        }
        
        return "redirect:/users";
    }

    /**
     * Delete a user
     */
    @RequestMapping(value = "/users/{id}/delete", method = RequestMethod.POST)
    public String deleteUser(@PathVariable Long id, RedirectAttributes redirectAttributes) {
        try {
            userService.deleteUser(id);
            redirectAttributes.addFlashAttribute("message", "User deleted successfully!");
        } catch (Exception e) {
            redirectAttributes.addFlashAttribute("error", "Error deleting user: " + e.getMessage());
        }
        
        return "redirect:/users";
    }

    /**
     * Validate user data
     */
    private boolean validateUser(User user, BindingResult bindingResult) {
        boolean isValid = true;
        
        if (user.getFirstName() == null || user.getFirstName().trim().isEmpty()) {
            bindingResult.rejectValue("firstName", "error.user.firstName", "First name is required");
            isValid = false;
        }
        
        if (user.getLastName() == null || user.getLastName().trim().isEmpty()) {
            bindingResult.rejectValue("lastName", "error.user.lastName", "Last name is required");
            isValid = false;
        }
        
        if (user.getEmail() == null || user.getEmail().trim().isEmpty()) {
            bindingResult.rejectValue("email", "error.user.email", "Email is required");
            isValid = false;
        } else if (!isValidEmail(user.getEmail())) {
            bindingResult.rejectValue("email", "error.user.email", "Please enter a valid email address");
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