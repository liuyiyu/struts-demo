package com.example.newapp.controller;

import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;

/**
 * Home Controller
 * Handles requests for the home/index page
 * 
 * Migrated from: com.example.action.IndexAction
 * 
 * US-01: As a user, I want to access the home page 
 * so that I can see the application's landing page
 */
@Controller
public class HomeController {

    /**
     * Handle root and index page requests
     * 
     * @return view name "home" which resolves to Tiles definition "home"
     *         or JSP at /WEB-INF/jsp/home.jsp
     */
    @GetMapping(value = {"/", "/index"})
    public String home() {
        return "home";
    }
}
