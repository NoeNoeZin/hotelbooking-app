package dao;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

import entity.Booking;
public class BookingDAO {
    private Connection connection;

    public BookingDAO(Connection connection) {
        this.connection = connection;
    }

    public int createBooking(Long id, double totalAmount, String paymentMethod) throws SQLException {
        // b.bookingDate column မပါတဲ့အတွက် SQL ထဲက ဖယ်ထုတ်လိုက်ပါသည်
        String sql = "INSERT INTO bookings (userId, total_amount, payment_method) VALUES (?, ?, ?)";
        
        try (PreparedStatement ps = connection.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS)) {
            ps.setLong(1, id);
            ps.setDouble(2, totalAmount);
            ps.setString(3, paymentMethod);
            
            int affectedRows = ps.executeUpdate();
            if (affectedRows > 0) {
                try (ResultSet rs = ps.getGeneratedKeys()) {
                    if (rs.next()) return rs.getInt(1);
                }
            }
        }
        return -1;
    }
    public void saveBookingDetail(int bookingId, int roomId, double pricePerNight) throws SQLException {
        // SQL Query မှာ checkIn နဲ့ checkOut ကိုပါ ထည့်လိုက်ပါပြီ
        String sql = "INSERT INTO booking_details (bookingId, roomId, pricePerNight, checkIn, checkOut) VALUES (?, ?, ?, CURRENT_DATE, CURRENT_DATE + INTERVAL 1 DAY)";
        
        try (PreparedStatement ps = connection.prepareStatement(sql)) {
            ps.setInt(1, bookingId);
            ps.setInt(2, roomId);
            ps.setDouble(3, pricePerNight);
            
            ps.executeUpdate();
        }
    }

    public List<Booking> getAllBookings() throws SQLException {
        List<Booking> list = new ArrayList<>();
        
        // b.bookingDate ကို Query ထဲကနေ ဖယ်ထုတ်လိုက်ပါသည်
        String sql = "SELECT b.bookingId, b.userId, u.userName, b.total_amount, " +
                     "h.hotelName, r.roomType " +
                     "FROM bookings b " +
                     "JOIN users u ON b.userId = u.userId " +
                     "LEFT JOIN booking_details bd ON b.bookingId = bd.bookingId " +
                     "LEFT JOIN rooms r ON bd.roomId = r.roomId " +
                     "LEFT JOIN hotels h ON r.hotelId = h.hotelId " +
                     "ORDER BY b.bookingId DESC"; // bookingDate အစား ID နဲ့ပဲ စီလိုက်ပါမယ်

        try (PreparedStatement ps = connection.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {
                Booking b = new Booking();
                b.setBookingId(rs.getInt("bookingId"));
                b.setUserId(rs.getInt("userId"));
                b.setUsername(rs.getString("userName"));
                b.setTotalPrice(rs.getDouble("total_amount"));
                b.setHotelName(rs.getString("hotelName"));
                b.setRoomType(rs.getString("roomType"));
                
                list.add(b);
            }
        }
        return list;
    }
    
    
   
}