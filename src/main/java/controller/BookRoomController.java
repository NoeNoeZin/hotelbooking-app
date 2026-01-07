package controller;

import java.io.IOException;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import dao.HotelDAO;
import databasesetup.DBConnection;
import entity.Room;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/bookRoom")
public class BookRoomController extends HttpServlet {
    /**
	 * 
	 */
	private static final long serialVersionUID = 1L;
	private HotelDAO hotelDAO;

    @Override
    public void init() {
        try {
            hotelDAO = new HotelDAO(DBConnection.getConnection());
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String roomIdParam = req.getParameter("roomId");
        if (roomIdParam == null) {
            resp.sendRedirect("userView");
            return;
        }
        
        int roomId = Integer.parseInt(roomIdParam);
        Room room = hotelDAO.getRoomById(roomId);

        // --- CART LOGIC ---
        HttpSession session = req.getSession();
        List<Room> cart = (List<Room>) session.getAttribute("cart");
        
        if (cart == null) {
            cart = new ArrayList<>();
        }
        
        // အခန်းက cart ထဲမှာ ရှိပြီးသားလား စစ်ပါ (Double မဖြစ်အောင်)
        boolean exists = false;
        for(Room r : cart) {
            if(r.getRoomId() == roomId) {
                exists = true;
                break;
            }
        }
        
        if(!exists) {
            cart.add(room);
        }

        session.setAttribute("cart", cart);
        // Cart ထဲထည့်ပြီးရင် Cart List ပြမယ့် page ကို သွားမယ်
        resp.sendRedirect("viewCart.jsp");
    }
}
