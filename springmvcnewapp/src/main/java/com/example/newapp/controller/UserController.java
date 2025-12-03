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
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

@Controller
public class UserController {

    @Autowired
    private UserService userService;

    @GetMapping("/user-list")
    public String listUsers(Model model) {
        model.addAttribute("users", userService.findAll());
        return "user-list";
    }

    @GetMapping("/user-form")
    public String showForm(@RequestParam(name = "id", required = false) Long id, Model model) {
        if (id != null) {
            return editUser(id, model);
        }
        model.addAttribute("user", new User());
        model.addAttribute("formTitle", "Add New User");
        return "user-form";
    }

    private String editUser(Long id, Model model) {
        User user = userService.findById(id);
        if (user == null) {
            return "redirect:/user-list";
        }
        model.addAttribute("user", user);
        model.addAttribute("formTitle", "Edit User");
        return "user-form";
    }

    @PostMapping("/user/save")
    public String saveUser(@Valid User user, BindingResult result, Model model, RedirectAttributes redirectAttributes) {
        if (result.hasErrors()) {
            model.addAttribute("formTitle", user.getId() == null ? "Add New User" : "Edit User");
            return "user-form";
        }

        try {
            if (user.getId() == null) {
                userService.save(user);
                redirectAttributes.addFlashAttribute("successMessage", "User saved successfully");
            } else {
                userService.update(user);
                redirectAttributes.addFlashAttribute("successMessage", "User updated successfully");
            }
            return "redirect:/user-list";
        } catch (IllegalArgumentException e) {
            result.rejectValue("email", "error.user", e.getMessage());
            model.addAttribute("formTitle", user.getId() == null ? "Add New User" : "Edit User");
            return "user-form";
        }
    }

    @GetMapping("/user/delete")
    public String deleteUser(@RequestParam("id") Long id, RedirectAttributes redirectAttributes) {
        try {
            userService.deleteById(id);
            redirectAttributes.addFlashAttribute("successMessage", "User deleted successfully");
        } catch (Exception e) {
            redirectAttributes.addFlashAttribute("errorMessage", "Error deleting user");
        }
        return "redirect:/user-list";
    }
}
