package dao;

import entity.Hotel;
import entity.Room;
import databasesetup.DBConnection;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class HotelDAO {
	private Connection connection;

	public HotelDAO(Connection connection) {
		this.connection = connection;
	}

	// ADD
	public boolean addHotel(Hotel hotel) {
	    // သင်ပေးထားသော column names: hotelName, location, description, rating, image_url
	    String sql = "INSERT INTO hotels (hotelName, location, description, rating, image_url) VALUES (?, ?, ?, ?, ?)";
	    
	    // Connection ကို Constructor ကနေ ရထားတဲ့ connection variable ကို သုံးပါမယ်
	    try (PreparedStatement ps = connection.prepareStatement(sql)) {
	        
	        ps.setString(1, hotel.getHotelName());
	        ps.setString(2, hotel.getLocation());
	        ps.setString(3, hotel.getDescription());
	        ps.setDouble(4, hotel.getRating());
	        ps.setString(5, hotel.getImageUrl());
	        
	        // executeUpdate() က record ဝင်သွားတဲ့ အရေအတွက်ကို return ပြန်ပါတယ်
	        int rowsInserted = ps.executeUpdate();
	        
	        return rowsInserted > 0; // record တစ်ခုဝင်သွားရင် true ပြန်ပေးပါမယ်
	        
	    } catch (SQLException e) {
	        System.err.println("Error in addHotel DAO: " + e.getMessage());
	        e.printStackTrace();
	        return false;
	    }
	}
	
	// delete
	public boolean deleteHotel(int hotelId) {
	    String sql = "DELETE FROM hotels WHERE hotelId = ?";
	    try (PreparedStatement ps = connection.prepareStatement(sql)) {
	        ps.setInt(1, hotelId);
	        return ps.executeUpdate() > 0;
	    } catch (SQLException e) {
	        e.printStackTrace();
	        return false;
	    }
	}

	// Edit 
	public Hotel getHotelById(int hotelId) {
	    String sql = "SELECT * FROM hotels WHERE hotelId = ?";
	    try (PreparedStatement ps = connection.prepareStatement(sql)) {
	        ps.setInt(1, hotelId);
	        ResultSet rs = ps.executeQuery();
	        if (rs.next()) {
	            Hotel h = new Hotel();
	            h.setHotelId(rs.getInt("hotelId"));
	            h.setHotelName(rs.getString("hotelName"));
	            h.setLocation(rs.getString("location"));
	            h.setDescription(rs.getString("description"));
	            h.setRating(rs.getDouble("rating"));
	            h.setImageUrl(rs.getString("image_url"));
	            return h;
	        }
	    } catch (SQLException e) { e.printStackTrace(); }
	    return null;
	}

	// update
	public boolean updateHotel(Hotel hotel) {
	    String sql = "UPDATE hotels SET hotelName=?, location=?, description=?, rating=?, image_url=? WHERE hotelId=?";
	    try (PreparedStatement ps = connection.prepareStatement(sql)) {
	        ps.setString(1, hotel.getHotelName());
	        ps.setString(2, hotel.getLocation());
	        ps.setString(3, hotel.getDescription());
	        ps.setDouble(4, hotel.getRating());
	        ps.setString(5, hotel.getImageUrl());
	        ps.setInt(6, hotel.getHotelId());
	        return ps.executeUpdate() > 0;
	    } catch (SQLException e) {
	        e.printStackTrace();
	        return false;
	    }
	}
	
    // SEARCH BY NAME
    public List<Hotel> searchByName(String keyword) {
        List<Hotel> list = new ArrayList<>();
        String sql = "SELECT * FROM hotels WHERE hotelName LIKE ?";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, "%" + keyword + "%");
            ResultSet rs = ps.executeQuery();
            while (rs.next()) list.add(extractHotel(rs));

        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }

  
 // GET ALL HOTELS
    public List<Hotel> getAllHotels() { 
        List<Hotel> list = new ArrayList<>();
        String sql = "SELECT * FROM hotels";
        
        // Debug: Connection ရှိမရှိ အရင်စစ်မယ်
        if (this.connection == null) {
            return list;
        }

        try (PreparedStatement ps = connection.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            while(rs.next()) {
                list.add(extractHotel(rs));
            }
        } catch (SQLException e) {
            System.out.println("SQL Error in getAllHotels: " + e.getMessage());
            e.printStackTrace();
        }
        return list;
    }


    // COMMON MAPPER
    private static Hotel extractHotel(ResultSet rs) throws SQLException {
        Hotel h = new Hotel();
        h.setHotelId(rs.getInt("hotelId"));
        h.setHotelName(rs.getString("hotelName"));
        h.setLocation(rs.getString("location"));
        h.setDescription(rs.getString("description"));
        h.setRating(rs.getDouble("rating"));
        h.setImageUrl(rs.getString("image_url"));
        return h;
    }
    
    // SEARCH BY LOCATION
    public List<Hotel> searchByLocation(String location) {
        List<Hotel> list = new ArrayList<>();
        String sql = "SELECT * FROM hotels WHERE location LIKE ?";
        try (PreparedStatement ps = connection.prepareStatement(sql)) {
            ps.setString(1, "%" + location + "%");
            ResultSet rs = ps.executeQuery();

            while(rs.next()) {
                list.add(extractHotel(rs));
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }
        return list;
    }

    
    // GET DISTINCT LOCATIONS
    public List<String> getAllLocations() {
        List<String> list = new ArrayList<>();
        String sql = "SELECT DISTINCT location FROM hotels";
        try (PreparedStatement ps = connection.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            while(rs.next()) {
                list.add(rs.getString("location"));
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }
        return list;
    }
    
 // Get rooms by hotelId
    public List<Room> getRoomsByHotelId(int hotelId) {
        List<Room> list = new ArrayList<>();
        String sql = "SELECT * FROM rooms WHERE hotelId=?";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, hotelId);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                Room r = new Room();
                r.setRoomId(rs.getInt("roomId"));
                r.setHotelId(rs.getInt("hotelId"));
                r.setRoomType(rs.getString("roomType"));
                r.setPricePerNight(rs.getDouble("pricePerNight"));
                r.setAvailability(rs.getBoolean("availability"));
                list.add(r);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }
    
 // Get single room by roomId
    public Room getRoomById(int roomId) {
        String sql = "SELECT * FROM rooms WHERE roomId = ?";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, roomId);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                Room r = new Room();
                r.setRoomId(rs.getInt("roomId"));
                r.setHotelId(rs.getInt("hotelId"));
                r.setRoomType(rs.getString("roomType"));
                r.setPricePerNight(rs.getDouble("pricePerNight"));
                r.setAvailability(rs.getBoolean("availability"));
                return r;
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
    }
    
 // Save booking to database
    public int saveBooking(int userId, double totalAmount, String method) {
        String sql = "INSERT INTO bookings (userId, total_amount, payment_method) VALUES (?, ?, ?)";
        try (PreparedStatement ps = connection.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS)) {
            ps.setInt(1, userId);
            ps.setDouble(2, totalAmount);
            ps.setString(3, method);
            ps.executeUpdate();
            
            ResultSet rs = ps.getGeneratedKeys();
            if (rs.next()) {
                return rs.getInt(1); // Booking ID ကို ပြန်ပေးမယ်
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return -1;
    }

    // ၂။ Booking Detail ကို တစ်ခန်းချင်းစီ သိမ်းမယ်
    public boolean saveBookingDetail(int bookingId, int roomId, Date checkIn, Date checkOut, double price) {
        String sql = "INSERT INTO booking_details (bookingId, roomId, checkIn, checkOut, pricePerNight) VALUES (?, ?, ?, ?, ?)";
        try (PreparedStatement ps = connection.prepareStatement(sql)) {
            ps.setInt(1, bookingId);
            ps.setInt(2, roomId);
            ps.setDate(3, checkIn);
            ps.setDate(4, checkOut);
            ps.setDouble(5, price);
            
            int row = ps.executeUpdate();
            
            // အခန်းကို Booked ဖြစ်သွားအောင် Status ပါ တစ်ခါတည်း update လုပ်မယ်
            if (row > 0) {
                updateRoomStatus(roomId, false);
                return true;
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }

    // ၃။ Room Status ကို Update လုပ်တဲ့ Function
    public void updateRoomStatus(int roomId, boolean available) {
        String sql = "UPDATE rooms SET availability = ? WHERE roomId = ?";
        try (PreparedStatement ps = connection.prepareStatement(sql)) {
            ps.setBoolean(1, available);
            ps.setInt(2, roomId);
            ps.executeUpdate();
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }

	
    
    
}