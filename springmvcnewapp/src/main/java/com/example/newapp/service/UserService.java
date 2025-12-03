package com.example.newapp.service;

import com.example.newapp.model.User;

import java.util.List;

/**
 * User service interface
 */
public interface UserService {
    
    /**
     * Retrieve all users from database
     * @return List of all users, ordered by ID
     */
    List<User> getAllUsers();
    
    /**
     * Retrieve user by ID
     * @param id User ID
     * @return User object if found, null otherwise
     */
    User getUserById(Long id);
    
    /**
     * Save user (insert if new, update if exists)
     * @param user User object to save
     */
    void save(User user);
    
    /**
     * Delete user by ID
     * @param id User ID to delete
     */
    void deleteUser(Long id);
}
