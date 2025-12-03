# Data Model Specification

**Feature**: Struts to Spring MVC Migration  
**Date**: 2025-12-03  
**Status**: Complete

---

## Overview

This document defines the data model for the Spring MVC user management application. The model consists of a single `User` entity with Jakarta validation annotations for field constraints.

---

## Entity: User

**Purpose**: Represents a user account in the system

**Package**: `com.example.newapp.model`

### Fields

| Field Name | Type | Constraints | Description |
|-----------|------|-------------|-------------|
| id | Long | Auto-generated, Primary Key | Unique identifier for the user |
| firstName | String | Required, Max 50 chars | User's first name |
| lastName | String | Required, Max 50 chars | User's last name |
| email | String | Required, Unique, Valid email format, Max 100 chars | User's email address |
| phone | String | Optional, Max 20 chars | User's phone number |

### Validation Rules

**Jakarta Bean Validation Annotations**:
```java
@NotBlank(message = "First name is required")
@Size(max = 50, message = "First name cannot exceed 50 characters")
private String firstName;

@NotBlank(message = "Last name is required")
@Size(max = 50, message = "Last name cannot exceed 50 characters")
private String lastName;

@NotBlank(message = "Email is required")
@Email(message = "Invalid email format")
@Size(max = 100, message = "Email cannot exceed 100 characters")
private String email;

@Size(max = 20, message = "Phone cannot exceed 20 characters")
private String phone;  // Nullable
```

**Business Rule Validation** (enforced in service layer):
- Email uniqueness: No two users can have the same email address
  - On create: Check if email exists before insert
  - On update: Check if email exists for a different user ID

### State Transitions

Not applicable - Users do not have lifecycle states. Records can be:
- **Created**: New user inserted into database
- **Active**: User exists in database
- **Updated**: User fields modified
- **Deleted**: User removed from database

No soft-delete or status field required per specification.

---

## Database Schema

**Table Name**: `users`

```sql
CREATE TABLE users (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    phone VARCHAR(20),
    CONSTRAINT uk_user_email UNIQUE (email)
);
```

### Indexes
- **Primary Key**: `id` (auto-generated, clustered index)
- **Unique Constraint**: `email` (prevents duplicates)

### Default Data (Seed Records)

```sql
INSERT INTO users (first_name, last_name, email, phone) VALUES
('John', 'Doe', 'john.doe@example.com', '555-0101'),
('Jane', 'Smith', 'jane.smith@example.com', '555-0102'),
('Mike', 'Johnson', 'mike.johnson@example.com', '555-0103');
```

---

## Entity Relationships

**None** - This is a single-entity application. No foreign keys or relationships exist.

---

## Data Access Patterns

### Create (Insert)
```java
// UserServiceImpl.java
public void save(User user) {
    if (user.getId() == null) {
        // Check email uniqueness
        if (emailExists(user.getEmail())) {
            throw new DuplicateEmailException("Email already exists");
        }
        
        // Insert new user
        String sql = "INSERT INTO users (first_name, last_name, email, phone) VALUES (?, ?, ?, ?)";
        jdbcTemplate.update(sql, user.getFirstName(), user.getLastName(), user.getEmail(), user.getPhone());
    } else {
        // Update existing user
        update(user);
    }
}
```

### Read (Select)
```java
// Get all users
public List<User> findAll() {
    String sql = "SELECT * FROM users ORDER BY id ASC";
    return jdbcTemplate.query(sql, new UserRowMapper());
}

// Get user by ID
public User findById(Long id) {
    String sql = "SELECT * FROM users WHERE id = ?";
    return jdbcTemplate.queryForObject(sql, new UserRowMapper(), id);
}

// RowMapper implementation
private static class UserRowMapper implements RowMapper<User> {
    @Override
    public User mapRow(ResultSet rs, int rowNum) throws SQLException {
        User user = new User();
        user.setId(rs.getLong("id"));
        user.setFirstName(rs.getString("first_name"));
        user.setLastName(rs.getString("last_name"));
        user.setEmail(rs.getString("email"));
        user.setPhone(rs.getString("phone"));
        return user;
    }
}
```

### Update
```java
public void update(User user) {
    // Check email uniqueness (exclude current user)
    if (emailExistsForOtherUser(user.getEmail(), user.getId())) {
        throw new DuplicateEmailException("Email already exists");
    }
    
    String sql = "UPDATE users SET first_name = ?, last_name = ?, email = ?, phone = ? WHERE id = ?";
    jdbcTemplate.update(sql, user.getFirstName(), user.getLastName(), user.getEmail(), user.getPhone(), user.getId());
}
```

### Delete
```java
public void deleteById(Long id) {
    String sql = "DELETE FROM users WHERE id = ?";
    jdbcTemplate.update(sql, id);
}
```

---

## Validation Error Handling

**Field-Level Errors** (Jakarta Validation):
- Display next to form fields using `<form:errors path="firstName" />`
- Example: "First name is required" appears below first name input

**Business Rule Errors** (Service Layer):
- Catch `DuplicateEmailException` in controller
- Add error to `BindingResult`: `result.rejectValue("email", "error.user", "Email already exists");`
- Display in JSP with `<form:errors path="email" />`

**Global Errors**:
- Unexpected database errors logged and shown as generic message
- Example: "An error occurred while processing your request. Please try again."

---

## Model Java Class

```java
package com.example.newapp.model;

import jakarta.validation.constraints.Email;
import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.Size;

/**
 * User entity representing a user account in the system.
 */
public class User {
    
    private Long id;
    
    @NotBlank(message = "First name is required")
    @Size(max = 50, message = "First name cannot exceed 50 characters")
    private String firstName;
    
    @NotBlank(message = "Last name is required")
    @Size(max = 50, message = "Last name cannot exceed 50 characters")
    private String lastName;
    
    @NotBlank(message = "Email is required")
    @Email(message = "Invalid email format")
    @Size(max = 100, message = "Email cannot exceed 100 characters")
    private String email;
    
    @Size(max = 20, message = "Phone cannot exceed 20 characters")
    private String phone;
    
    // Constructors
    public User() {}
    
    public User(String firstName, String lastName, String email, String phone) {
        this.firstName = firstName;
        this.lastName = lastName;
        this.email = email;
        this.phone = phone;
    }
    
    // Getters and Setters
    public Long getId() { return id; }
    public void setId(Long id) { this.id = id; }
    
    public String getFirstName() { return firstName; }
    public void setFirstName(String firstName) { this.firstName = firstName; }
    
    public String getLastName() { return lastName; }
    public void setLastName(String lastName) { this.lastName = lastName; }
    
    public String getEmail() { return email; }
    public void setEmail(String email) { this.email = email; }
    
    public String getPhone() { return phone; }
    public void setPhone(String phone) { this.phone = phone; }
    
    @Override
    public String toString() {
        return "User{id=" + id + ", firstName='" + firstName + "', lastName='" + lastName + 
               "', email='" + email + "', phone='" + phone + "'}";
    }
}
```

---

## Summary

The data model consists of a single **User** entity with:
- 5 fields (id, firstName, lastName, email, phone)
- Jakarta Bean Validation for field-level constraints
- Service-layer validation for email uniqueness
- Simple CRUD operations using JdbcTemplate
- H2 in-memory database with auto-initialization

This model maintains complete feature parity with the Struts application while using modern Jakarta validation standards.
