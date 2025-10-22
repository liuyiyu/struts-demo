# Data Model: Struts to Spring MVC Migration

**Date**: October 21, 2025  
**Feature**: Struts to Spring MVC Migration  
**Phase**: 1 - Design

## Entity Overview

The migration maintains the existing data model structure with no changes to entity definitions. The focus is on framework migration while preserving data layer integrity.

## Core Entities

### User Entity

**Purpose**: Represents user information in the user management system

**Attributes**:
- `id: Long` - Primary key, auto-generated
- `firstName: String` - User's first name (required, max 50 characters)
- `lastName: String` - User's last name (required, max 50 characters)  
- `email: String` - User's email address (required, unique, max 100 characters)
- `phone: String` - User's phone number (optional, max 20 characters)

**Validation Rules** (inherited from Struts implementation):
- firstName: Required, non-empty
- lastName: Required, non-empty
- email: Required, non-empty, valid email format, unique in database
- phone: Optional, valid phone format if provided

**Database Mapping**:
```sql
CREATE TABLE users (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    phone VARCHAR(20)
)
```

**State Transitions**: 
- New → Created (via form submission)
- Created → Updated (via edit form)
- Created/Updated → Deleted (via delete action)

**Relationships**: None (standalone entity in this demo application)

## Data Access Layer

### UserService

**Purpose**: Provides business logic and data access operations for User entities

**Current Implementation**: Singleton pattern with direct JDBC operations
**Migration Changes**: 
- Add `@Service` annotation for Spring management
- Maintain existing method signatures and functionality
- Constructor injection available for controllers

**Operations**:
- `getAllUsers(): List<User>` - Retrieve all users
- `getUserById(Long id): User` - Retrieve user by ID  
- `saveUser(User user): void` - Create or update user
- `deleteUser(Long id): void` - Remove user by ID
- `validateUser(User user): List<String>` - Validate user data

**Database Connection**: H2 in-memory database (unchanged)
- URL: `jdbc:h2:mem:testdb;DB_CLOSE_DELAY=-1`
- User: `sa`
- Password: `` (empty)

## Migration Impact on Data Layer

**Preserved Elements**:
- User entity class (no changes required)
- Database schema and connection configuration
- All CRUD operation signatures and behavior
- Existing validation logic

**Framework Changes**:
- UserService managed by Spring container instead of singleton pattern
- Controllers receive UserService via dependency injection
- Transaction management potential (future enhancement, not in scope)

**Data Consistency**: No migration of data required - in-memory database recreated on each application start with sample data.