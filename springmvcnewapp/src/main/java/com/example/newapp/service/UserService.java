package com.example.newapp.service;

import com.example.newapp.model.User;
import java.util.List;

public interface UserService {
    List<User> findAll();
    User findById(Long id);
    void save(User user);
    void update(User user);
    void deleteById(Long id);
    boolean emailExists(String email);
    boolean emailExistsForOtherUser(String email, Long userId);
}
