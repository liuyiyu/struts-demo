package com.example.newapp.controller;

import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;

/**
 * Controller for handling home page requests.
 * 
 * This controller replaces the legacy IndexAction from Struts 2,
 * providing a simple home page display with navigation to user management features.
 */
@Controller
public class HomeController {
    
    /**
     * Display the application home page.
     * Handles both root URL (/) and /home path.
     * 
     * @return the view name for the home page
     */
    @GetMapping({"/", "/home"})
    public String home() {
        return "home";
    }
}
