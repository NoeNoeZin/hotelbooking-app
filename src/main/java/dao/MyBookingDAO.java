package dao;

import java.sql.Connection;
import java.sql.Date;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import databasesetup.DBConnection;
import lombok.Getter;
import lombok.Setter;

@Getter 
@Setter
public class MyBookingDAO {
    private int id;
    private String username;  
    private String hotelName;
    private String roomType;     
    private String method; 
    private Date checkIn;
    private Date checkOut;
    
    public List<MyBookingDAO> getMyBookingDetails(Long userId) {
        List<MyBookingDAO> list = new ArrayList<>();
       
        String sql = "SELECT b.bookingId, u.username, h.hotelName, r.roomType, b.payment_method, bd.checkIn, bd.checkOut " +
                "FROM bookings b " +
                "JOIN users u ON b.userId = u.userId " + 
                "JOIN booking_details bd ON b.bookingId = bd.bookingId " +
                "JOIN rooms r ON bd.roomId = r.roomId " +
                "JOIN hotels h ON r.hotelId = h.hotelId " +
                "WHERE b.userId = ?";
        
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            
            ps.setLong(1, userId);
            ResultSet rs = ps.executeQuery();
            
            while (rs.next()) {
                MyBookingDAO booking = new MyBookingDAO();
                
                // ၁။ ID ကို mapping လုပ်ပါ
                booking.setId(rs.getInt("bookingId")); 
                booking.setUsername(rs.getString("username"));
                booking.setHotelName(rs.getString("hotelName"));
                booking.setRoomType(rs.getString("roomType"));
                booking.setMethod(rs.getString("payment_method"));
                booking.setCheckIn(rs.getDate("checkIn"));
                booking.setCheckOut(rs.getDate("checkOut")); 
                
                list.add(booking);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }

    public void updateBookingDates(int bookingId, String checkIn, String checkOut) {
        // Master-Detail စနစ်မှာ ရက်စွဲတွေက booking_details table ထဲမှာ ရှိနေတဲ့အတွက် အဲ့ဒီမှာ သွားပြင်ရပါမယ်
        String sql = "UPDATE booking_details SET checkIn = ?, checkOut = ? WHERE bookingId = ?";
        
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            
            ps.setDate(1, java.sql.Date.valueOf(checkIn));
            ps.setDate(2, java.sql.Date.valueOf(checkOut));
            ps.setInt(3, bookingId);
            
            int rowsAffected = ps.executeUpdate();
            
            if (rowsAffected > 0) {
                System.out.println("Booking ID: " + bookingId + " details updated successfully.");
            }
            
        } catch (Exception e) {
            System.out.println("Error updating booking details: " + e.getMessage());
            e.printStackTrace();
        }
    }
    
}