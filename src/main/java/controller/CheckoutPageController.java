package controller;

import java.io.IOException;
import java.sql.Connection;
import java.sql.SQLException;
import java.util.List;

import dao.BookingDAO;
import dao.PaymentDAO;
import databasesetup.DBConnection;
import entity.Room;
import entity.User;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/checkout")
public class CheckoutPageController extends HttpServlet {
    private static final long serialVersionUID = 1L;
    
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        HttpSession session = req.getSession();
        System.err.println("!!! CONTROLLER REACHED !!!");
        User user = (User) session.getAttribute("user");
        @SuppressWarnings("unchecked")
		List<Room> cart = (List<Room>) session.getAttribute("cart");

        double totalAmount = 0;
        for(Room r : cart) totalAmount += r.getPricePerNight();

        try (Connection conn = DBConnection.getConnection()) {
            conn.setAutoCommit(false); 
            System.out.println("DEBUG: Connection success. Starting transaction...");

            BookingDAO bookingDAO = new BookingDAO(conn);
            PaymentDAO paymentDAO = new PaymentDAO(conn);

            int bookingId = bookingDAO.createBooking(user.getId(), totalAmount, "Credit Card");
            System.out.println("DEBUG: Booking ID generated: " + bookingId);

            if (bookingId > 0) {
                for (Room room : cart) {
                    System.out.println("DEBUG: Saving detail for Room ID: " + room.getRoomId());
                    bookingDAO.saveBookingDetail(bookingId, room.getRoomId(), room.getPricePerNight());
                }

                System.out.println("DEBUG: Inserting Payment...");
                boolean isPaid = paymentDAO.insertPayment(bookingId, totalAmount);
                System.out.println("DEBUG: Payment success status: " + isPaid);

                if (isPaid) {
                    conn.commit(); 
                    System.out.println("DEBUG: Transaction COMMITTED successfully!");
                    session.removeAttribute("cart");
                    resp.sendRedirect("bookingConfirm.jsp");
                } else {
                    System.out.println("DEBUG: Payment failed. Rolling back...");
                    conn.rollback();
                }
            } else {
                System.out.println("DEBUG: Booking failed. Rolling back...");
                conn.rollback();
            }
        } catch (SQLException e) {
            System.out.println("DEBUG: SQL Exception caught: " + e.getMessage());
            e.printStackTrace();
        }}
        
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {

        if (req.getSession().getAttribute("user") == null) {
            resp.sendRedirect("login.jsp");
            return;
        }
        req.getRequestDispatcher("checkout.jsp").forward(req, resp);
    }
}