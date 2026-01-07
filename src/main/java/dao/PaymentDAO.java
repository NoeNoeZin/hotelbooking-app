package dao;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

import entity.Payment;

public class PaymentDAO {
    private Connection connection;

    public PaymentDAO(Connection connection) {
        this.connection = connection;
    }

    public boolean insertPayment(int bookingId, double totalAmount) throws SQLException {
        String sql = "INSERT INTO payments (bookingId, total_amount, payDate) VALUES (?, ?, CURRENT_TIMESTAMP)";
            try (PreparedStatement ps = connection.prepareStatement(sql)) {
            
            ps.setInt(1, bookingId);
            
            ps.setDouble(2, totalAmount);
            int result = ps.executeUpdate();
            return result > 0;
        } catch (SQLException e) {
            System.out.println("Insert Payment Error: " + e.getMessage());
            throw e; // controller ဆီကို error ပြန်ပို့ပေးရပါမယ်
        }
    }
    public List<Payment> getAllPayments() throws SQLException {
        List<Payment> list = new ArrayList<>();
        
        // b.roomId အစား bd.roomId ကို သုံးရပါမယ်
        String sql = "SELECT p.bookingId, u.userName, h.hotelName, r.roomType, p.payDate, p.total_amount " +
                     "FROM payments p " +
                     "JOIN bookings b ON p.bookingId = b.bookingId " +
                     "JOIN users u ON b.userId = u.userId " +
                     "JOIN booking_details bd ON b.bookingId = bd.bookingId " +
                     "JOIN rooms r ON bd.roomId = r.roomId " + 
                     "JOIN hotels h ON r.hotelId = h.hotelId " +
                     "ORDER BY p.payDate DESC";

        try (PreparedStatement ps = connection.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                Payment p = new Payment();
                p.setBookingId(rs.getInt("bookingId"));
                p.setUsername(rs.getString("userName"));
                p.setHotelName(rs.getString("hotelName"));
                p.setRoomType(rs.getString("roomType"));
                p.setPayDate(rs.getTimestamp("payDate"));
                p.setTotal_amount(rs.getDouble("total_amount"));
                list.add(p);
            }
        }
        return list;
    }
   
	
    

}