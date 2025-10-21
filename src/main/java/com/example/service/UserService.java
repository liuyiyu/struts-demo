package com.example.service;

import com.example.model.User;
import com.example.repository.UserRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import jakarta.annotation.PostConstruct;
import java.util.List;
import java.util.Optional;

/**
 * User service class using Spring Data JPA
 */
@Service
@Transactional
public class UserService {
    
    @Autowired
    private UserRepository userRepository;
    
    /**
     * Initialize sample data after service creation
     */
    @PostConstruct
    public void initSampleData() {
        // Only add sample data if no users exist
        if (userRepository.count() == 0) {
            userRepository.save(new User("John", "Doe", "john.doe@example.com", "123-456-7890"));
            userRepository.save(new User("Jane", "Smith", "jane.smith@example.com", "987-654-3210"));
            userRepository.save(new User("Bob", "Johnson", "bob.johnson@example.com", "555-123-4567"));
        }
    }
    
    /**
     * Get all users
     * @return List of all users
     */
    public List<User> getAllUsers() {
        return userRepository.findAll();
    }
    
    /**
     * Get user by ID
     * @param id User ID
     * @return User if found, null otherwise
     */
    public User getUserById(Long id) {
        Optional<User> user = userRepository.findById(id);
        return user.orElse(null);
    }
    
    /**
     * Save or update user
     * @param user User to save
     * @return Saved user
     */
    public User saveUser(User user) {
        return userRepository.save(user);
    }
    
    /**
     * Delete user by ID
     * @param id User ID to delete
     * @return true if user was deleted, false if not found
     */
    public boolean deleteUser(Long id) {
        if (userRepository.existsById(id)) {
            userRepository.deleteById(id);
            return true;
        }
        return false;
    }
    
    /**
     * Check if user exists by email
     * @param email Email to check
     * @return true if user exists with the given email
     */
    public boolean existsByEmail(String email) {
        return userRepository.existsByEmail(email);
    }
    
    /**
     * Find user by email
     * @param email Email to search for
     * @return User if found, null otherwise
     */
    public User findByEmail(String email) {
        Optional<User> user = userRepository.findByEmail(email);
        return user.orElse(null);
    }
}