package com.example.newapp.controller;

import com.example.newapp.model.User;
import com.example.newapp.service.UserService;
import jakarta.validation.Validation;
import jakarta.validation.Validator;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Test;
import org.mockito.Mock;
import org.mockito.MockitoAnnotations;
import org.springframework.test.web.servlet.MockMvc;
import org.springframework.test.web.servlet.setup.MockMvcBuilders;
import org.springframework.validation.beanvalidation.LocalValidatorFactoryBean;
import org.springframework.web.servlet.view.InternalResourceViewResolver;

import java.util.Arrays;
import java.util.List;

import static org.hamcrest.Matchers.*;
import static org.mockito.ArgumentMatchers.any;
import static org.mockito.Mockito.verify;
import static org.mockito.Mockito.when;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.get;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.post;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.*;

/**
 * Unit tests for UserController.
 * 
 * Tests the user management functionality using Spring MVC Test framework
 * with Mockito for service layer mocking.
 */
class UserControllerTest {
    
    private MockMvc mockMvc;
    
    @Mock
    private UserService userService;
    
    @BeforeEach
    void setUp() {
        MockitoAnnotations.openMocks(this);
        
        UserController userController = new UserController(userService);
        
        // Create a ViewResolver to avoid circular view path errors in tests
        InternalResourceViewResolver viewResolver = new InternalResourceViewResolver();
        viewResolver.setPrefix("/WEB-INF/jsp/");
        viewResolver.setSuffix(".jsp");
        
        // Create a validator for JSR-303 validation
        LocalValidatorFactoryBean validator = new LocalValidatorFactoryBean();
        validator.afterPropertiesSet();
        
        mockMvc = MockMvcBuilders.standaloneSetup(userController)
                .setViewResolvers(viewResolver)
                .setValidator(validator)
                .build();
    }
    
    /**
     * Test that GET request to /users returns user list page.
     * Verifies that the endpoint is accessible, returns the correct view,
     * and the model contains the list of users.
     */
    @Test
    void testListUsers() throws Exception {
        // Prepare test data
        User user1 = new User();
        user1.setId(1L);
        user1.setFirstName("John");
        user1.setLastName("Doe");
        user1.setEmail("john.doe@example.com");
        user1.setPhone("123-456-7890");
        
        User user2 = new User();
        user2.setId(2L);
        user2.setFirstName("Jane");
        user2.setLastName("Smith");
        user2.setEmail("jane.smith@example.com");
        user2.setPhone("098-765-4321");
        
        List<User> users = Arrays.asList(user1, user2);
        
        // Mock service behavior
        when(userService.getAllUsers()).thenReturn(users);
        
        // Perform request and verify response
        mockMvc.perform(get("/users"))
                .andExpect(status().isOk())
                .andExpect(view().name("users/user-list"))
                .andExpect(model().attributeExists("users"))
                .andExpect(model().attribute("users", hasSize(2)))
                .andExpect(model().attribute("users", hasItem(
                        allOf(
                                hasProperty("id", is(1L)),
                                hasProperty("firstName", is("John")),
                                hasProperty("lastName", is("Doe"))
                        )
                )))
                .andExpect(model().attribute("users", hasItem(
                        allOf(
                                hasProperty("id", is(2L)),
                                hasProperty("firstName", is("Jane")),
                                hasProperty("lastName", is("Smith"))
                        )
                )));
    }
    
    /**
     * Test that GET request to /users/new shows new user form.
     * Verifies that the endpoint is accessible, returns the correct view,
     * and the model contains a new User object.
     */
    @Test
    void testShowNewUserForm() throws Exception {
        mockMvc.perform(get("/users/new"))
                .andExpect(status().isOk())
                .andExpect(view().name("users/user-form"))
                .andExpect(model().attributeExists("user"))
                .andExpect(model().attribute("user", hasProperty("id", nullValue())));
    }
    
    /**
     * Test that POST request to /users with valid data saves the user.
     * Verifies that the user is saved, redirects to user list,
     * and a success flash message is set.
     */
    @Test
    void testSaveUserWithValidData() throws Exception {
        mockMvc.perform(post("/users")
                        .param("firstName", "John")
                        .param("lastName", "Doe")
                        .param("email", "john.doe@example.com")
                        .param("phone", "123-456-7890"))
                .andExpect(status().is3xxRedirection())
                .andExpect(redirectedUrl("/users"))
                .andExpect(flash().attributeExists("message"));
        
        // Verify that the service save method was called
        verify(userService).save(any(User.class));
    }
    
    /**
     * Test that POST request to /users with validation errors returns to form.
     * Verifies that when required fields are missing, the form is redisplayed
     * and the BindingResult contains errors.
     */
    @Test
    void testSaveUserWithValidationErrors() throws Exception {
        mockMvc.perform(post("/users")
                        .param("firstName", "")
                        .param("lastName", "")
                        .param("email", ""))
                .andExpect(status().isOk())
                .andExpect(view().name("users/user-form"))
                .andExpect(model().attributeHasFieldErrors("user", "firstName", "lastName", "email"));
    }
    
    /**
     * Test that GET request to /users/edit with valid userId loads the user.
     * Verifies that the user is loaded from the service and added to the model.
     */
    @Test
    void testEditUserWithValidId() throws Exception {
        // Prepare test data
        User existingUser = new User(1L, "John", "Doe", "john.doe@example.com", "123-456-7890");
        
        // Mock service behavior
        when(userService.getUserById(1L)).thenReturn(existingUser);
        
        // Perform request and verify
        mockMvc.perform(get("/users/edit")
                        .param("userId", "1"))
                .andExpect(status().isOk())
                .andExpect(view().name("users/user-form"))
                .andExpect(model().attributeExists("user"))
                .andExpect(model().attribute("user", hasProperty("id", is(1L))))
                .andExpect(model().attribute("user", hasProperty("firstName", is("John"))))
                .andExpect(model().attribute("user", hasProperty("lastName", is("Doe"))))
                .andExpect(model().attribute("user", hasProperty("email", is("john.doe@example.com"))));
        
        // Verify service interaction
        verify(userService).getUserById(1L);
    }
    
    /**
     * Test that GET request to /users/edit with invalid userId returns 404.
     * Verifies that when a user is not found, a 404 status is returned.
     */
    @Test
    void testEditUserWithInvalidId() throws Exception {
        // Mock service to return null (user not found)
        when(userService.getUserById(999L)).thenReturn(null);
        
        // Perform request and verify 404 status
        mockMvc.perform(get("/users/edit")
                        .param("userId", "999"))
                .andExpect(status().isNotFound());
        
        // Verify service interaction
        verify(userService).getUserById(999L);
    }
    
    /**
     * Test that POST request to /users with existing user ID updates the user.
     * Verifies that the update message is displayed and user is saved.
     */
    @Test
    void testSaveUserUpdateScenario() throws Exception {
        mockMvc.perform(post("/users")
                        .param("id", "1")
                        .param("firstName", "Jane")
                        .param("lastName", "Smith")
                        .param("email", "jane.smith@example.com")
                        .param("phone", "987-654-3210"))
                .andExpect(status().is3xxRedirection())
                .andExpect(redirectedUrl("/users"))
                .andExpect(flash().attribute("message", "User updated successfully!"));
        
        // Verify that the service save method was called
        verify(userService).save(any(User.class));
    }
}
