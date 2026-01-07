package controller;

import java.io.IOException;
import java.util.List;
import entity.Room; 
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/removeFromCart")
public class RemoveFromCartController extends HttpServlet { // ဒီ Class တစ်ခုပဲ ရှိရပါမယ်
    private static final long serialVersionUID = 1L;

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        String roomIdStr = request.getParameter("roomId");
        
        if (roomIdStr != null) {
            try {
                int roomId = Integer.parseInt(roomIdStr);
                HttpSession session = request.getSession();
                
                // Session ထဲက cart list ကို ယူခြင်း
                List<Room> cart = (List<Room>) session.getAttribute("cart");
                
                if (cart != null) {
                    // ID တူတဲ့ အခန်းကို ဖယ်ထုတ်ခြင်း
                    cart.removeIf(room -> room.getRoomId() == roomId);
                    session.setAttribute("cart", cart);
                }
            } catch (NumberFormatException e) {
                e.printStackTrace();
            }
        }
        
        // ဖျက်ပြီးရင် viewCart Controller ဆီကို ပြန်ပို့ခြင်း
        response.sendRedirect("viewCart");
    }
}