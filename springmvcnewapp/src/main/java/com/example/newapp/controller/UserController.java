package com.example.newapp.controller;

import com.example.newapp.model.User;
import com.example.newapp.service.UserService;
import jakarta.validation.Valid;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.validation.BindingResult;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import java.util.List;

/**
 * User Controller
 * Handles all user-related requests (CRUD operations)
 */
@Controller
@RequestMapping("/users")
public class UserController {

    private final UserService userService;

    @Autowired
    public UserController(UserService userService) {
        this.userService = userService;
    }

    /**
     * Display list of all users
     * URL: GET /users/list
     * View: user-list.jsp
     */
    @GetMapping("/list")
    public String list(Model model) {
        List<User> users = userService.getAllUsers();
        System.out.println("DEBUG: Number of users retrieved: " + users.size());
        for (User user : users) {
            System.out.println("DEBUG: User - " + user.getFirstName() + " " + user.getLastName() + " (" + user.getEmail() + ")");
        }
        model.addAttribute("users", users);
        return "user-list";
    }

    /**
     * Display empty form for new user
     * URL: GET /users/form
     * View: user-form.jsp
     */
    @GetMapping("/form")
    public String showForm(Model model) {
        model.addAttribute("user", new User());
        return "user-form";
    }

    /**
     * Display form for editing existing user
     * URL: GET /users/edit/{id}
     * View: user-form.jsp or redirect to list on error
     */
    @GetMapping("/edit/{id}")
    public String edit(@PathVariable Long id, Model model, RedirectAttributes redirectAttrs) {
        User user = userService.getUserById(id);
        if (user == null) {
            redirectAttrs.addFlashAttribute("error", "User not found with ID: " + id);
            return "redirect:/users/list";
        }
        model.addAttribute("user", user);
        return "user-form";
    }

    /**
     * Save user (create or update)
     * URL: POST /users/save
     * Success: Redirect to list with success message
     * Validation Error: Return to form with errors
     */
    @PostMapping("/save")
    public String save(@Valid @ModelAttribute("user") User user,
                       BindingResult result,
                       RedirectAttributes redirectAttrs) {
        if (result.hasErrors()) {
            return "user-form";
        }

        try {
            userService.save(user);
            String message = (user.getId() == null)
                    ? "User created successfully!"
                    : "User updated successfully!";
            redirectAttrs.addFlashAttribute("message", message);
        } catch (Exception e) {
            redirectAttrs.addFlashAttribute("error", "Error saving user: " + e.getMessage());
        }

        return "redirect:/users/list";
    }

    /**
     * Delete user by ID
     * URL: GET /users/delete/{id}
     * Success: Redirect to list with success message
     */
    @GetMapping("/delete/{id}")
    public String delete(@PathVariable Long id, RedirectAttributes redirectAttrs) {
        try {
            userService.deleteUser(id);
            redirectAttrs.addFlashAttribute("message", "User deleted successfully!");
        } catch (Exception e) {
            redirectAttrs.addFlashAttribute("error", "Error deleting user: " + e.getMessage());
        }
        return "redirect:/users/list";
    }
}
