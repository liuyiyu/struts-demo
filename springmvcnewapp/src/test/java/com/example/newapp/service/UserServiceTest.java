package com.example.newapp.service;

import com.example.newapp.dao.UserDao;
import com.example.newapp.model.User;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.extension.ExtendWith;
import org.mockito.InjectMocks;
import org.mockito.Mock;
import org.mockito.junit.jupiter.MockitoExtension;

import java.util.Arrays;
import java.util.List;

import static org.junit.jupiter.api.Assertions.*;
import static org.mockito.ArgumentMatchers.any;
import static org.mockito.Mockito.*;

/**
 * Unit tests for UserService using mocked DAO
 */
@ExtendWith(MockitoExtension.class)
class UserServiceTest {

    @Mock
    private UserDao userDao;

    @InjectMocks
    private UserServiceImpl userService;

    private User testUser;

    @BeforeEach
    void setUp() {
        testUser = new User();
        testUser.setId(1L);
        testUser.setFirstName("John");
        testUser.setLastName("Doe");
        testUser.setEmail("john.doe@example.com");
        testUser.setPhone("123-456-7890");
    }

    @Test
    void testGetAllUsers() {
        List<User> users = Arrays.asList(testUser);
        when(userDao.findAll()).thenReturn(users);

        List<User> result = userService.getAllUsers();

        assertNotNull(result);
        assertEquals(1, result.size());
        assertEquals("John", result.get(0).getFirstName());
        verify(userDao, times(1)).findAll();
    }

    @Test
    void testGetUserById() {
        when(userDao.findById(1L)).thenReturn(testUser);

        User result = userService.getUserById(1L);

        assertNotNull(result);
        assertEquals("John", result.getFirstName());
        verify(userDao, times(1)).findById(1L);
    }

    @Test
    void testSaveNewUser() {
        User newUser = new User();
        newUser.setFirstName("Jane");
        newUser.setLastName("Smith");
        newUser.setEmail("jane.smith@example.com");

        when(userDao.insert(any(User.class))).thenReturn(2L);

        userService.save(newUser);

        verify(userDao, times(1)).insert(newUser);
        verify(userDao, never()).update(any(User.class));
    }

    @Test
    void testSaveExistingUser() {
        when(userDao.update(testUser)).thenReturn(1);

        userService.save(testUser);

        verify(userDao, times(1)).update(testUser);
        verify(userDao, never()).insert(any(User.class));
    }

    @Test
    void testDeleteUser() {
        when(userDao.delete(1L)).thenReturn(1);

        userService.deleteUser(1L);

        verify(userDao, times(1)).delete(1L);
    }
}
