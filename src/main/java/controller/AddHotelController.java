package controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.sql.Connection;
import java.sql.SQLException;

import dao.HotelDAO;
import entity.Hotel;
import databasesetup.DBConnection;

@WebServlet("/addHotel") 
public class AddHotelController extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        // 1. Form မှ Data များကို လက်ခံခြင်း
        String hotelName = request.getParameter("hotelName");
        String location = request.getParameter("location");
        String description = request.getParameter("description");
        String imageUrl = request.getParameter("image_url");
        
     
        double rating = 0.0;
        String ratingStr = request.getParameter("rating");
        if (ratingStr != null && !ratingStr.isEmpty()) {
            rating = Double.parseDouble(ratingStr);
        }

        // 2. Hotel Object တည်ဆောက်ခြင်း
        Hotel hotel = new Hotel();
        hotel.setHotelName(hotelName);
        hotel.setLocation(location);
        hotel.setDescription(description);
        hotel.setRating(rating);
        hotel.setImageUrl(imageUrl);

        // 3. Database ထဲသို့ သိမ်းခြင်း
        try (Connection conn = DBConnection.getConnection()) {
            HotelDAO hotelDAO = new HotelDAO(conn);
            boolean success = hotelDAO.addHotel(hotel);

            if (success) {
                // အောင်မြင်လျှင် Dashboard သို့ ပြန်ပို့မည်
                response.sendRedirect("adminDashboard");
            } else {
                // မအောင်မြင်လျှင် Form ဆီသို့ error message နှင့် ပြန်ပို့မည်
                request.setAttribute("errorMessage", "Failed to add hotel. Please try again.");
                request.getRequestDispatcher("addHotel.jsp").forward(request, response);
            }
        } catch (SQLException e) {
            e.printStackTrace();
            response.sendError(HttpServletResponse.SC_INTERNAL_SERVER_ERROR, "Database Error: " + e.getMessage());
        }
    }
}