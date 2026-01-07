package controller;

import java.io.IOException;
import java.sql.Date;
import java.sql.SQLException;
import java.util.List;

import dao.HotelDAO;
import databasesetup.DBConnection;
import entity.Room;
import entity.User;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/confirmBooking")
public class ConfirmBookingController extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private HotelDAO hotelDAO;

    @Override
    public void init() throws ServletException {
        try {
            hotelDAO = new HotelDAO(DBConnection.getConnection());
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        HttpSession session = req.getSession();
        List<Room> cart = (List<Room>) session.getAttribute("cart");
        User user = (User) session.getAttribute("user");

        // ၁။ Cart သို့မဟုတ် User မရှိရင် ပြန်လှည့်ခိုင်းခြင်း
        if (cart == null || cart.isEmpty() || user == null) {
            resp.sendRedirect("userView");
            return;
        }

        try {
            // ၂။ Form မှ Data များ ယူခြင်း
            String checkInStr = req.getParameter("checkIn");
            String checkOutStr = req.getParameter("checkOut");
            String method = req.getParameter("method");
            Date checkIn = Date.valueOf(checkInStr);
            Date checkOut = Date.valueOf(checkOutStr);

            // ၃။ စုစုပေါင်း ကျသင့်ငွေကို Cart ထဲရှိ အခန်းများပေါ်မူတည်၍ တွက်ချက်ခြင်း
            double totalAmount = 0;
            for (Room r : cart) {
                totalAmount += r.getPricePerNight();
            }

            // ၄။ Master Table (bookings) ထဲသို့ အရင်သိမ်းပြီး Booking ID ယူခြင်း
            int bookingId = hotelDAO.saveBooking(user.getId().intValue(), totalAmount, method);

            if (bookingId != -1) {
                boolean allDetailsSuccess = true;

                // ၅။ Detail Table (booking_details) ထဲသို့ တစ်ခန်းချင်းစီ Loop ပတ်၍ သိမ်းခြင်း
                for (Room room : cart) {
                    boolean success = hotelDAO.saveBookingDetail(bookingId, room.getRoomId(), checkIn, checkOut, room.getPricePerNight());
                    
                    if (success) {
                        // ၆။ အောင်မြင်လျှင် အခန်း Status ကိုပါ တစ်ခါတည်း Update လုပ်ခြင်း
                        hotelDAO.updateRoomStatus(room.getRoomId(), false);
                    } else {
                        allDetailsSuccess = false;
                    }
                }

                if (allDetailsSuccess) {
                    session.removeAttribute("cart"); // အကုန်အောင်မြင်မှ Cart ကို ရှင်းမည်
                    req.setAttribute("message", "All rooms booked successfully! Your Booking ID is: " + bookingId);
                } else {
                    req.setAttribute("message", "Some room details could not be saved.");
                }
            } else {
                req.setAttribute("message", "Failed to create Booking Master Record.");
            }

        } catch (Exception e) {
            e.printStackTrace();
            req.setAttribute("message", "System Error: " + e.getMessage());
        }
        
        req.getRequestDispatcher("bookingResult.jsp").forward(req, resp);
    }
}