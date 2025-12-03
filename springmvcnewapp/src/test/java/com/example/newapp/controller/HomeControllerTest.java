package com.example.newapp.controller;

import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Test;
import org.springframework.test.web.servlet.MockMvc;
import org.springframework.test.web.servlet.setup.MockMvcBuilders;
import org.springframework.web.servlet.view.InternalResourceViewResolver;

import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.get;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.status;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.view;

/**
 * Unit tests for HomeController.
 * 
 * Tests the home page display functionality using Spring MVC Test framework.
 */
class HomeControllerTest {
    
    private MockMvc mockMvc;
    
    @BeforeEach
    void setUp() {
        HomeController homeController = new HomeController();
        
        // Create a ViewResolver to avoid circular view path errors in tests
        InternalResourceViewResolver viewResolver = new InternalResourceViewResolver();
        viewResolver.setPrefix("/WEB-INF/jsp/");
        viewResolver.setSuffix(".jsp");
        
        mockMvc = MockMvcBuilders.standaloneSetup(homeController)
                .setViewResolvers(viewResolver)
                .build();
    }
    
    /**
     * Test that GET request to root URL (/) returns home page.
     * Verifies that the endpoint is accessible and returns the correct view.
     */
    @Test
    void testHomePageAtRoot() throws Exception {
        mockMvc.perform(get("/"))
                .andExpect(status().isOk())
                .andExpect(view().name("home"));
    }
    
    /**
     * Test that GET request to /home returns home page.
     * Verifies that the /home endpoint is accessible and returns the correct view.
     */
    @Test
    void testHomePageAtHomePath() throws Exception {
        mockMvc.perform(get("/home"))
                .andExpect(status().isOk())
                .andExpect(view().name("home"));
    }
}
