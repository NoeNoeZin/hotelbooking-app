package controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.sql.Connection;
import java.sql.SQLException;
import java.util.List;

import dao.BookingDAO;
import dao.HotelDAO;
import entity.Booking;
import entity.Hotel;
import databasesetup.DBConnection;

@WebServlet("/hotel")
public class HotelController extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        String action = request.getParameter("action");
        if (action == null) action = "list"; // Default က list ပြမယ်

        try (Connection conn = DBConnection.getConnection()) {
            HotelDAO dao = new HotelDAO(conn);

            switch (action) {
            case "list":
                List<Hotel> hotelList = dao.getAllHotels();
                request.setAttribute("hotels", hotelList);
                BookingDAO bookingDao = new BookingDAO(conn); 
                List<Booking> bookingList = bookingDao.getAllBookings(); 
                request.setAttribute("bookings", bookingList);
                request.getRequestDispatcher("adminview.jsp").forward(request, response);
                break;

                case "edit":
                    int editId = Integer.parseInt(request.getParameter("id"));
                    Hotel hotel = dao.getHotelById(editId);
                    request.setAttribute("hotel", hotel);
                    request.getRequestDispatcher("editHotel.jsp").forward(request, response);
                    break;

                case "delete":
                    int deleteId = Integer.parseInt(request.getParameter("id"));
                    dao.deleteHotel(deleteId);
                    response.sendRedirect("hotel?action=list");
                    break;
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }

    // POST Request: Create (Add) နှင့် Update (Save) လုပ်ခြင်း
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        String action = request.getParameter("action");
        
        // Form Data များ ယူခြင်း
        String hotelName = request.getParameter("hotelName");
        String location = request.getParameter("location");
        String description = request.getParameter("description");
        double rating = Double.parseDouble(request.getParameter("rating"));
        String imageUrl = request.getParameter("image_url");

        Hotel hotel = new Hotel();
        hotel.setHotelName(hotelName);
        hotel.setLocation(location);
        hotel.setDescription(description);
        hotel.setRating(rating);
        hotel.setImageUrl(imageUrl);

        try (Connection conn = DBConnection.getConnection()) {
            HotelDAO dao = new HotelDAO(conn);

            if ("update".equals(action)) {
                // UPDATE
                int id = Integer.parseInt(request.getParameter("hotelId"));
                hotel.setHotelId(id);
                dao.updateHotel(hotel);
            } else {
                // CREATE (Add New)
                dao.addHotel(hotel);
            }
            response.sendRedirect("hotel?action=list");
            
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }
}