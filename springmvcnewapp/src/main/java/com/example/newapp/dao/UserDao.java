package com.example.newapp.dao;

import com.example.newapp.model.User;
import java.util.List;

/**
 * User Data Access Object Interface
 * Defines CRUD operations for User entity
 */
public interface UserDao {

    /**
     * Retrieve all users
     * @return List of all users
     */
    List<User> findAll();

    /**
     * Find user by ID
     * @param id User ID
     * @return User object or null if not found
     */
    User findById(Long id);

    /**
     * Insert a new user
     * @param user User object to insert
     * @return Generated user ID
     */
    Long insert(User user);

    /**
     * Update existing user
     * @param user User object with updated data
     * @return Number of rows affected
     */
    int update(User user);

    /**
     * Delete user by ID
     * @param id User ID to delete
     * @return Number of rows affected
     */
    int delete(Long id);
}
