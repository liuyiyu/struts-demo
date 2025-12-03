package com.example.newapp.controller;

import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.extension.ExtendWith;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.test.context.ContextConfiguration;
import org.springframework.test.context.junit.jupiter.SpringExtension;
import org.springframework.test.context.web.WebAppConfiguration;
import org.springframework.test.web.servlet.MockMvc;
import org.springframework.test.web.servlet.setup.MockMvcBuilders;
import org.springframework.web.context.WebApplicationContext;

import com.example.newapp.config.WebMvcConfig;

import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.get;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.status;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.view;

/**
 * Unit tests for HomeController
 * 
 * Tests US-01 Acceptance Criteria:
 * AC-01: GET / returns 200 OK and renders home view
 * AC-02: GET /index returns 200 OK and renders home view
 */
@ExtendWith(SpringExtension.class)
@ContextConfiguration(classes = {WebMvcConfig.class})
@WebAppConfiguration
public class HomeControllerTest {

    @Autowired
    private WebApplicationContext webApplicationContext;

    private MockMvc mockMvc;

    /**
     * Setup MockMvc before each test
     */
    @org.junit.jupiter.api.BeforeEach
    public void setup() {
        this.mockMvc = MockMvcBuilders.webAppContextSetup(this.webApplicationContext).build();
    }

    /**
     * Test AC-01: Root path "/" should return home view with 200 OK
     */
    @Test
    public void testRootPath_ReturnsHomeView() throws Exception {
        mockMvc.perform(get("/"))
                .andExpect(status().isOk())
                .andExpect(view().name("home"));
    }

    /**
     * Test AC-02: Index path "/index" should return home view with 200 OK
     */
    @Test
    public void testIndexPath_ReturnsHomeView() throws Exception {
        mockMvc.perform(get("/index"))
                .andExpect(status().isOk())
                .andExpect(view().name("home"));
    }

    /**
     * Test that controller is properly instantiated and available in context
     */
    @Test
    public void testHomeControllerExists() {
        HomeController controller = webApplicationContext.getBean(HomeController.class);
        assert controller != null : "HomeController should be registered in Spring context";
    }
}
