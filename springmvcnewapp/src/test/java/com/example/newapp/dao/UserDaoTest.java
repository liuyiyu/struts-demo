package com.example.newapp.dao;

import com.example.newapp.model.User;
import org.junit.jupiter.api.AfterEach;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Test;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.jdbc.datasource.embedded.EmbeddedDatabase;
import org.springframework.jdbc.datasource.embedded.EmbeddedDatabaseBuilder;
import org.springframework.jdbc.datasource.embedded.EmbeddedDatabaseType;

import java.util.List;

import static org.junit.jupiter.api.Assertions.*;

/**
 * Integration tests for UserDao using embedded H2 database
 */
class UserDaoTest {

    private EmbeddedDatabase db;
    private UserDao userDao;

    @BeforeEach
    void setUp() {
        db = new EmbeddedDatabaseBuilder()
                .setType(EmbeddedDatabaseType.H2)
                .setName("testdb-" + System.currentTimeMillis()) // Unique database name per test
                .addScript("classpath:schema.sql")
                .addScript("classpath:data.sql")
                .build();

        JdbcTemplate jdbcTemplate = new JdbcTemplate(db);
        userDao = new UserDaoImpl(jdbcTemplate);
    }

    @AfterEach
    void tearDown() {
        if (db != null) {
            db.shutdown();
        }
    }

    @Test
    void testFindAll() {
        List<User> users = userDao.findAll();
        assertNotNull(users);
        assertEquals(3, users.size(), "Should have 3 users from data.sql");
    }

    @Test
    void testFindById() {
        User user = userDao.findById(1L);
        assertNotNull(user);
        assertEquals("John", user.getFirstName());
        assertEquals("Doe", user.getLastName());
        assertEquals("john.doe@example.com", user.getEmail());
    }

    @Test
    void testFindByIdNotFound() {
        User user = userDao.findById(999L);
        assertNull(user, "Should return null for non-existent user");
    }

    @Test
    void testInsert() {
        User newUser = new User();
        newUser.setFirstName("Alice");
        newUser.setLastName("Smith");
        newUser.setEmail("alice.smith@example.com");
        newUser.setPhone("555-1234");

        Long id = userDao.insert(newUser);
        assertNotNull(id);
        assertTrue(id > 0);

        User foundUser = userDao.findById(id);
        assertNotNull(foundUser);
        assertEquals("Alice", foundUser.getFirstName());
        assertEquals("alice.smith@example.com", foundUser.getEmail());
    }

    @Test
    void testUpdate() {
        User user = userDao.findById(1L);
        assertNotNull(user);

        user.setFirstName("Johnny");
        user.setPhone("999-8888");
        int rowsAffected = userDao.update(user);

        assertEquals(1, rowsAffected);

        User updatedUser = userDao.findById(1L);
        assertEquals("Johnny", updatedUser.getFirstName());
        assertEquals("999-8888", updatedUser.getPhone());
    }

    @Test
    void testDelete() {
        int rowsAffected = userDao.delete(1L);
        assertEquals(1, rowsAffected);

        User deletedUser = userDao.findById(1L);
        assertNull(deletedUser, "User should be deleted");

        List<User> users = userDao.findAll();
        assertEquals(2, users.size(), "Should have 2 users remaining");
    }
}
