package com.fashionstore.dao;

import com.fashionstore.model.User;

public interface UserDAO {

    // Register User
    boolean registerUser(User user);

    // Login User
    User loginUser(String email, String password);

    // Get User by ID
    User getUserById(int userId);

    // Get User by Email
    User getUserByEmail(String email);

    // Check whether email already exists
    boolean emailExists(String email);

    // Update User Profile
    boolean updateUser(User user);

    // Change Password
    boolean changePassword(int userId, String newPassword);

}