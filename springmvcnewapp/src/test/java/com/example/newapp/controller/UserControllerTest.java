package com.example.newapp.controller;

import com.example.newapp.model.User;
import com.example.newapp.service.UserService;
import jakarta.validation.Validation;
import jakarta.validation.Validator;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.extension.ExtendWith;
import org.mockito.InjectMocks;
import org.mockito.Mock;
import org.mockito.junit.jupiter.MockitoExtension;
import org.springframework.test.web.servlet.MockMvc;
import org.springframework.test.web.servlet.setup.MockMvcBuilders;
import org.springframework.validation.beanvalidation.LocalValidatorFactoryBean;

import java.util.Arrays;
import java.util.List;

import static org.mockito.ArgumentMatchers.any;
import static org.mockito.Mockito.*;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.get;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.post;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.*;

/**
 * Unit tests for UserController
 */
@ExtendWith(MockitoExtension.class)
class UserControllerTest {

    @Mock
    private UserService userService;

    @InjectMocks
    private UserController userController;

    private MockMvc mockMvc;
    private User testUser;

    @BeforeEach
    void setUp() {
        LocalValidatorFactoryBean validator = new LocalValidatorFactoryBean();
        validator.afterPropertiesSet();
        
        mockMvc = MockMvcBuilders.standaloneSetup(userController)
                .setValidator(validator)
                .build();

        testUser = new User();
        testUser.setId(1L);
        testUser.setFirstName("John");
        testUser.setLastName("Doe");
        testUser.setEmail("john.doe@example.com");
        testUser.setPhone("123-456-7890");
    }

    @Test
    void testListUsers() throws Exception {
        List<User> users = Arrays.asList(testUser);
        when(userService.getAllUsers()).thenReturn(users);

        mockMvc.perform(get("/users/list"))
                .andExpect(status().isOk())
                .andExpect(view().name("user-list"))
                .andExpect(model().attributeExists("users"))
                .andExpect(model().attribute("users", users));

        verify(userService, times(1)).getAllUsers();
    }

    @Test
    void testShowForm() throws Exception {
        mockMvc.perform(get("/users/form"))
                .andExpect(status().isOk())
                .andExpect(view().name("user-form"))
                .andExpect(model().attributeExists("user"));
    }

    @Test
    void testEditExistingUser() throws Exception {
        when(userService.getUserById(1L)).thenReturn(testUser);

        mockMvc.perform(get("/users/edit/1"))
                .andExpect(status().isOk())
                .andExpect(view().name("user-form"))
                .andExpect(model().attributeExists("user"))
                .andExpect(model().attribute("user", testUser));

        verify(userService, times(1)).getUserById(1L);
    }

    @Test
    void testEditUserNotFound() throws Exception {
        when(userService.getUserById(999L)).thenReturn(null);

        mockMvc.perform(get("/users/edit/999"))
                .andExpect(status().is3xxRedirection())
                .andExpect(redirectedUrl("/users/list"))
                .andExpect(flash().attributeExists("error"));

        verify(userService, times(1)).getUserById(999L);
    }

    @Test
    void testSaveValidUser() throws Exception {
        mockMvc.perform(post("/users/save")
                        .param("firstName", "John")
                        .param("lastName", "Doe")
                        .param("email", "john.doe@example.com")
                        .param("phone", "123-456-7890"))
                .andExpect(status().is3xxRedirection())
                .andExpect(redirectedUrl("/users/list"))
                .andExpect(flash().attributeExists("message"));

        verify(userService, times(1)).save(any(User.class));
    }

    @Test
    void testSaveInvalidUser() throws Exception {
        mockMvc.perform(post("/users/save")
                        .param("firstName", "")
                        .param("lastName", "Doe")
                        .param("email", "invalid-email"))
                .andExpect(status().isOk())
                .andExpect(view().name("user-form"))
                .andExpect(model().attributeHasFieldErrors("user", "firstName", "email"));

        verify(userService, never()).save(any(User.class));
    }

    @Test
    void testDeleteUser() throws Exception {
        doNothing().when(userService).deleteUser(1L);

        mockMvc.perform(get("/users/delete/1"))
                .andExpect(status().is3xxRedirection())
                .andExpect(redirectedUrl("/users/list"))
                .andExpect(flash().attributeExists("message"));

        verify(userService, times(1)).deleteUser(1L);
    }
}
