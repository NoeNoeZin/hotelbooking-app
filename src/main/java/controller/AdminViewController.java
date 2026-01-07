package controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import dao.UserDAO;
import dao.HotelDAO;
import dao.PaymentDAO;
import dao.BookingDAO;
import dao.RoomDAO; 
import entity.User;
import entity.Hotel;
import entity.Payment;
import entity.Booking;
import entity.Room; 
import databasesetup.DBConnection;

import java.io.IOException;
import java.sql.Connection;
import java.util.List;

@WebServlet("/adminDashboard")
public class AdminViewController extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("role") == null || 
             !"ADMIN".equalsIgnoreCase(session.getAttribute("role").toString())) {
            response.sendRedirect("login.jsp");
            return;
        }

        try (Connection conn = DBConnection.getConnection()) {
            
            UserDAO userDAO = new UserDAO(conn);
            HotelDAO hotelDAO = new HotelDAO(conn);
            BookingDAO bookingDAO = new BookingDAO(conn);
            RoomDAO roomDAO = new RoomDAO(conn); 
            PaymentDAO paymentDAO =new PaymentDAO(conn);

            // --- SEARCH LOGIC START ---
            // JSP ကပို့လိုက်တဲ့ keyword ကို ယူပါတယ်
            String keyword = request.getParameter("keyword");
            List<User> users;

            if (keyword != null && !keyword.trim().isEmpty()) {
                // keyword ပါလာရင် Search လုပ်တဲ့ method ကိုခေါ်မယ်
                users = userDAO.searchUsers(keyword);
            } else {
                // keyword မပါရင် အကုန်ပြမယ်
                users = userDAO.getAllUsers();
            }
            // --- SEARCH LOGIC END ---

            List<Hotel> hotels = hotelDAO.getAllHotels();
            List<Booking> bookings = bookingDAO.getAllBookings();
            List<Room> rooms = roomDAO.getAllRooms(); 
            List<Payment> payments = paymentDAO.getAllPayments();

            // JSP မှာ သုံးမယ့် Attribute နာမည်တွေ သတ်မှတ်ခြင်း
            request.setAttribute("users", users);
            request.setAttribute("hotels", hotels);
            request.setAttribute("bookings", bookings);
            request.setAttribute("rooms", rooms);
            request.setAttribute("payments", payments); 

            request.getRequestDispatcher("adminview.jsp").forward(request, response);

        } catch (Exception e) {
            e.printStackTrace();
            response.sendError(HttpServletResponse.SC_INTERNAL_SERVER_ERROR, "Dashboard Error: " + e.getMessage());
        }
        
    }
}