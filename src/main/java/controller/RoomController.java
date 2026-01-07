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
import dao.RoomDAO;
import entity.Hotel;
import entity.Room;
import databasesetup.DBConnection;

@WebServlet("/room")
public class RoomController extends HttpServlet {
    private static final long serialVersionUID = 1L;

    // GET
 // doGet အပိုင်းကို ဒီလို အစားထိုးပါ
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        String action = request.getParameter("action");
        if (action == null) action = "list";

        try (Connection conn = DBConnection.getConnection()) {
            RoomDAO dao = new RoomDAO(conn);

            switch (action) {
                case "list":
                    dao.HotelDAO hotelDao = new dao.HotelDAO(conn);
                    request.setAttribute("hotels", hotelDao.getAllHotels());
                    
                    BookingDAO bookingDao = new BookingDAO(conn);
                    request.setAttribute("bookings", bookingDao.getAllBookings());

                    request.setAttribute("rooms", dao.getAllRooms());
                    request.getRequestDispatcher("adminview.jsp").forward(request, response);
                    break;

                case "addForm":
                    // HotelDAO ကို connection ထည့်ပြီး object ဆောက်
                    dao.HotelDAO hDao = new dao.HotelDAO(conn); 
                    List<Hotel> hList = hDao.getAllHotels();
                    
                    // JSP ဆီ data ပို့တဲ့ အမည် "hotels" (အသေး) ဖြစ်ရပါမယ်
                    request.setAttribute("hotels", hList); 
                    
                    // JSP ဆီ forward လုပ်
                    request.getRequestDispatcher("addroom.jsp").forward(request, response);
                    break;

                case "edit":
                    int editId = Integer.parseInt(request.getParameter("id"));
                    request.setAttribute("room", dao.getRoomById(editId));
                    dao.HotelDAO hDaoEdit = new dao.HotelDAO(conn);
                    request.setAttribute("hotels", hDaoEdit.getAllHotels());
                    request.getRequestDispatcher("roomedit.jsp").forward(request, response);
                    break;

                case "delete":
                    int delId = Integer.parseInt(request.getParameter("id"));
                    dao.deleteRoom(delId);
                    response.sendRedirect("room?action=list");
                    break;
            } // switch ပိတ်သည်
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }

    // POST Request: Room အသစ်ထည့်ခြင်း နှင့် ပြင်ဆင်ခြင်း
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        String action = request.getParameter("action");
        
        // Form Data များ ယူခြင်း (သင့်ရဲ့ Variable နာမည်များဖြင့်)
        int hotelId = Integer.parseInt(request.getParameter("hotelId"));
        String roomType = request.getParameter("roomType");
        double pricePerNight = Double.parseDouble(request.getParameter("pricePerNight"));
        
        // Availability ကို Checkbox ဖြစ်ပါက "on" သို့မဟုတ် null ဖြစ်မည်
     // doPost ထဲက availability ယူတဲ့ code ကို အောက်ပါအတိုင်း ပြင်ပါ
        String availParam = request.getParameter("availability");
        boolean availability = "true".equals(availParam);

        Room room = new Room();
        room.setHotelId(hotelId);
        room.setRoomType(roomType);
        room.setPricePerNight(pricePerNight);
        room.setAvailability(availability);

        try (Connection conn = DBConnection.getConnection()) {
            RoomDAO dao = new RoomDAO(conn);

            if ("update".equals(action)) {
                // UPDATE လုပ်ငန်းစဉ်
                int roomId = Integer.parseInt(request.getParameter("roomId"));
                room.setRoomId(roomId);
                dao.updateRoom(room);
            } else {
                // CREATE လုပ်ငန်းစဉ်
                dao.addRoom(room);
            }
            
            // အောင်မြင်လျှင် List စာမျက်နှာသို့ ပြန်ပို့မည်
            response.sendRedirect("room?action=list&hotelId=" + hotelId);
            
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }
}