package entity;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import lombok.AllArgsConstructor;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

@Getter
@Setter
@NoArgsConstructor 
@AllArgsConstructor 
public class User {
    
    private Long id;
    private String userName;
    private String password; 
    private String email;    
    private Role role;
    
    // JSP Register အတွက် Constructor
    public User(String userName, String password, String email) {
        this.userName = userName;
        this.password = password;
        this.email = email;
        this.role = Role.USER; 
    }
    
    public User(Long id, String userName, String email, Role role) {
        this.id = id;
        this.userName = userName;
        this.email = email;
        this.role = role;
    }

    public String getUserNameById(Long userId) {
        String name = "";
        String sql = "SELECT userName FROM users WHERE id = ?";
        try (Connection con = databasesetup.DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            
            ps.setLong(1, userId);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                name = rs.getString("userName");
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return name;
    }
    }