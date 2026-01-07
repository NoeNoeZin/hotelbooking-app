package dao;

import entity.Room;
import databasesetup.DBConnection;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class RoomDAO {
	
	private Connection connection;

	public RoomDAO(Connection connection) {
		this.connection = connection;
	}

    // ADD
    public boolean addRoom(Room r) {
        String sql = "INSERT INTO rooms(hotelId,roomType,pricePerNight,availability) VALUES (?,?,?,?)";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, r.getHotelId());
            ps.setString(2, r.getRoomType());
            ps.setDouble(3, r.getPricePerNight());
            ps.setBoolean(4, r.isAvailability());
            return ps.executeUpdate() > 0;

        } catch (Exception e) {
            e.printStackTrace();
        }
        return false;
    }

    // UPDATE
    public boolean updateRoom(Room r) {
        String sql = "UPDATE rooms SET roomType=?,pricePerNight=?,availability=? WHERE roomId=?";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, r.getRoomType());
            ps.setDouble(2, r.getPricePerNight());
            ps.setBoolean(3, r.isAvailability());
            ps.setInt(4, r.getRoomId());
            return ps.executeUpdate() > 0;

        } catch (Exception e) {
            e.printStackTrace();
        }
        return false;
    }

    // DELETE
    public boolean deleteRoom(int roomId) {
        String sql = "DELETE FROM rooms WHERE roomId=?";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, roomId);
            return ps.executeUpdate() > 0;

        } catch (Exception e) {
            e.printStackTrace();
        }
        return false;
    }

    // SEARCH BY ID
    public Room getRoomById(int id) {
        String sql = "SELECT * FROM rooms WHERE roomId=?";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, id);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) return extractRoom(rs);

        } catch (Exception e) {
            e.printStackTrace();
        }
        return null;
    }

    private Room extractRoom(ResultSet rs) throws SQLException {
        Room r = new Room();
        r.setRoomId(rs.getInt("roomId"));
        r.setHotelId(rs.getInt("hotelId"));
        r.setRoomType(rs.getString("roomType"));
        r.setPricePerNight(rs.getDouble("pricePerNight"));
        r.setAvailability(rs.getBoolean("availability"));
        return r;
    }
    
    public List<Room> getRoomsByHotel(int hotelId) {
        List<Room> list = new ArrayList<>();
        String sql = "SELECT * FROM rooms WHERE hotelId=?";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, hotelId);
            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                list.add(extractRoom(rs));
            }
        } catch (Exception e) {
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

    public List<Room> getAllRooms() {
        List<Room> list = new ArrayList<>();
        // JOIN သုံးပြီး hotels table ထဲက hotelName ကိုပါ ယူလိုက်ပါမယ်
        String sql = "SELECT r.*, h.hotelName FROM rooms r JOIN hotels h ON r.hotelId = h.hotelId"; 
        
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            
            while (rs.next()) {
                Room r = new Room();
                r.setRoomId(rs.getInt("roomId"));
                r.setHotelId(rs.getInt("hotelId"));
                r.setRoomType(rs.getString("roomType"));
                r.setPricePerNight(rs.getDouble("pricePerNight"));
                r.setAvailability(rs.getBoolean("availability"));
                r.setHotelName(rs.getString("hotelName")); 
                
                list.add(r);
            }
        } catch (Exception e) { 
            e.printStackTrace(); 
        }
        return list;
    }
    
    
}