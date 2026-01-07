package controller;
 
import dao.MyBookingDAO; 
import entity.User;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;
import java.util.List;

@WebServlet("/mybookings")
public class MyBookingController extends HttpServlet {
    
	private static final long serialVersionUID = 1L;

	protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("user");

        if (user != null) {
   
        	Long userId = user.getId(); 
        	MyBookingDAO dao = new MyBookingDAO();
        	List<MyBookingDAO> list = dao.getMyBookingDetails(userId);
        	System.out.print("booking count: "+ list.size());
            
        	request.setAttribute("bookingList", list);
        	request.getRequestDispatcher("mybooking.jsp").forward(request, response);
            
        } else {
            response.sendRedirect("login.jsp");
        }
    }
	@Override
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
	    // ၁။ Form မှ data များ ယူခြင်း
	    int bookingId = Integer.parseInt(request.getParameter("bookingId"));
	    String checkIn = request.getParameter("checkIn");
	    String checkOut = request.getParameter("checkOut");
	    MyBookingDAO dao = new MyBookingDAO();
	    dao.updateBookingDates(bookingId, checkIn, checkOut);

	    response.sendRedirect("mybookings");
	}
}