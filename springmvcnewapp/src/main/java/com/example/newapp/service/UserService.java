package com.example.newapp.service;

import com.example.newapp.model.User;
import java.util.List;

/**
 * User Service Interface
 * Defines business logic operations for User management
 */
public interface UserService {

    /**
     * Get all users
     * @return List of all users
     */
    List<User> getAllUsers();

    /**
     * Get user by ID
     * @param id User ID
     * @return User object or null if not found
     */
    User getUserById(Long id);

    /**
     * Save user (create or update)
     * If user.id is null, creates new user
     * If user.id exists, updates existing user
     * @param user User object to save
     */
    void save(User user);

    /**
     * Delete user by ID
     * @param id User ID to delete
     */
    void deleteUser(Long id);
}
