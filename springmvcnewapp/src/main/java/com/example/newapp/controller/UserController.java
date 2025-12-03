package com.example.newapp.controller;

import com.example.newapp.model.User;
import com.example.newapp.service.UserService;
import jakarta.validation.Valid;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.validation.BindingResult;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.server.ResponseStatusException;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;
import org.springframework.http.HttpStatus;

import java.util.List;

/**
 * Controller for handling user management operations.
 * 
 * This controller replaces the legacy UserAction from Struts 2,
 * providing CRUD operations for user management using Spring MVC.
 */
@Controller
@RequestMapping("/users")
public class UserController {
    
    private final UserService userService;
    
    /**
     * Constructor injection for UserService.
     * 
     * @param userService the user service to handle business logic
     */
    @Autowired
    public UserController(UserService userService) {
        this.userService = userService;
    }
    
    /**
     * List all users.
     * Retrieves all users from the database and displays them in a table.
     * 
     * @param model the Spring MVC model to hold view data
     * @return the view name for the user list page
     */
    @GetMapping
    public String listUsers(Model model) {
        List<User> users = userService.getAllUsers();
        model.addAttribute("users", users);
        return "users/user-list";
    }
    
    /**
     * Show the form for creating a new user.
     * Creates a new empty User object and adds it to the model.
     * 
     * @param model the Spring MVC model to hold view data
     * @return the view name for the user form page
     */
    @GetMapping("/new")
    public String showNewUserForm(Model model) {
        model.addAttribute("user", new User());
        return "users/user-form";
    }
    
    /**
     * Show the form for editing an existing user.
     * Loads the user from the database and adds it to the model.
     * 
     * @param userId the ID of the user to edit
     * @param model the Spring MVC model to hold view data
     * @return the view name for the user form page
     * @throws ResponseStatusException if user is not found (404 status)
     */
    @GetMapping("/edit")
    public String editUser(@RequestParam("userId") Long userId, Model model) {
        User user = userService.getUserById(userId);
        
        if (user == null) {
            throw new ResponseStatusException(HttpStatus.NOT_FOUND, "User not found with ID: " + userId);
        }
        
        model.addAttribute("user", user);
        return "users/user-form";
    }
    
    /**
     * Save a user (create or update).
     * Validates the user data and saves it to the database.
     * 
     * @param user the user object to save (bound from form data)
     * @param bindingResult the validation result
     * @param redirectAttributes attributes to pass to the redirect
     * @return redirect to user list on success, or return to form on validation error
     */
    @PostMapping
    public String saveUser(@Valid User user, BindingResult bindingResult, RedirectAttributes redirectAttributes) {
        // If validation errors exist, return to form
        if (bindingResult.hasErrors()) {
            return "users/user-form";
        }
        
        try {
            // Determine if this is a create or update operation
            boolean isUpdate = (user.getId() != null);
            
            userService.save(user);
            
            // Add success message based on create vs update
            if (isUpdate) {
                redirectAttributes.addFlashAttribute("message", "User updated successfully!");
            } else {
                redirectAttributes.addFlashAttribute("message", "User created successfully!");
            }
            
            return "redirect:/users";
        } catch (Exception e) {
            redirectAttributes.addFlashAttribute("error", "Error saving user: " + e.getMessage());
            return "redirect:/users";
        }
    }
}
