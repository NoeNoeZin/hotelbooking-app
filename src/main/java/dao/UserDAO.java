package dao;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;
import entity.Role;
import entity.User;

public class UserDAO {

    private Connection connection;

    public UserDAO(Connection connection) {
        this.connection = connection;
    }

    // --- 1. Get User By ID ---
    public User getUserById(Long id) {
        String sql = "SELECT * FROM users WHERE userId = ?"; // column name userId ဖြစ်ရပါမယ်
        try (PreparedStatement stmt = connection.prepareStatement(sql)) {
            stmt.setLong(1, id);
            try (ResultSet rs = stmt.executeQuery()) {
                if (rs.next()) {
                    return mapResultSetToUser(rs);
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
    }

    // --- 2. Save User (Register) ---
    public boolean saveUser(User user) {
        String sql = "INSERT INTO users (userName, password, email, role) VALUES (?, ?, ?, ?)";
        try (PreparedStatement stmt = connection.prepareStatement(sql)) {
            stmt.setString(1, user.getUserName());
            stmt.setString(2, user.getPassword());
            stmt.setString(3, user.getEmail());
            stmt.setString(4, user.getRole().name().toUpperCase());
            
            return stmt.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }

    // --- 3. Get All Users (Dashboard အတွက် အဓိကလိုအပ်ချက်) ---
    public List<User> getAllUsers() {
        List<User> list = new ArrayList<>();
        String sql = "SELECT * FROM users"; 
        
        try (PreparedStatement ps = connection.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            
            while (rs.next()) {
                // mapResultSetToUser ကို သုံးခြင်းဖြင့် error ကင်းစေပါတယ်
                list.add(mapResultSetToUser(rs)); 
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return list;
    }

    // --- 4. Login အတွက် Email/Username နဲ့ စစ်ဆေးခြင်း ---
    public User getUsersByEmail(String emailOrUsername) {
        String sql = "SELECT * FROM users WHERE email = ? OR userName = ?";
        try (PreparedStatement stmt = connection.prepareStatement(sql)) {
            String input = emailOrUsername.trim(); 
            stmt.setString(1, input);
            stmt.setString(2, input);

            try (ResultSet rs = stmt.executeQuery()) {
                if (rs.next()) {
                    return mapResultSetToUser(rs);
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
    }

    // --- Helper Method: ResultSet မှ User Object ပြောင်းရန် ---
    private User mapResultSetToUser(ResultSet rs) throws SQLException {
        User u = new User();
        // User.java ထဲက field name တွေအတိုင်း သေချာထည့်ပေးပါ
        u.setId(rs.getLong("userId")); 
        u.setUserName(rs.getString("userName"));
        u.setPassword(rs.getString("password"));
        u.setEmail(rs.getString("email"));
        
        // Role Enum ပြောင်းလဲခြင်း
        String roleStr = rs.getString("role");
        if (roleStr != null) {
            try {
                u.setRole(Role.valueOf(roleStr.toUpperCase()));
            } catch (IllegalArgumentException e) {
                u.setRole(Role.USER); // error ရှိရင် default user ပေးမယ်
            }
        }
        return u;
    }

	public boolean updateUser(User user) {
		// TODO Auto-generated method stub
		return false;
	}

	public List<User> searchUsers(String keyword) throws java.sql.SQLException {
	    List<User> list = new java.util.ArrayList<>();
	    String sql = "SELECT * FROM users WHERE userName LIKE ? OR email LIKE ?";
	    try (java.sql.PreparedStatement ps = connection.prepareStatement(sql)) {
	        String searchKey = "%" + keyword + "%";
	        ps.setString(1, searchKey);
	        ps.setString(2, searchKey);
	        try (java.sql.ResultSet rs = ps.executeQuery()) {
	            while (rs.next()) {
	                User u = new User();
	                u.setId(rs.getLong("userId"));
	                u.setUserName(rs.getString("userName"));
	                u.setEmail(rs.getString("email"));
	                u.setRole(entity.Role.valueOf(rs.getString("role").toUpperCase()));
	                list.add(u);
	            }
	        }
	    }
	    return list;
	}
	
	

 
}