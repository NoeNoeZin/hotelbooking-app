package controller;

import java.io.IOException;
import java.sql.Connection;
import java.sql.SQLException;

import dao.HotelDAO;
import dao.UserDAO;
import databasesetup.DBConnection;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/index")
public class IndexController extends HttpServlet {

    /**
	 * 
	 */
	private static final long serialVersionUID = 1L;
	private Connection connection;
    private HotelDAO hotelDAO;
	
	  @Override
	    public void init() throws ServletException {
	        try {
	            connection = DBConnection.getConnection();
	            if (connection != null) {
	                hotelDAO= new HotelDAO(connection);
	            }
	        } catch (SQLException e) {
	            e.printStackTrace();
	        }
	    }

	protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        String location = req.getParameter("location");
        System.out.println("Hotel count = " + hotelDAO.getAllHotels().size());
        // FIRST LOAD & ALL
        if (location == null || location.equals("all")) {
            req.setAttribute("hotels", hotelDAO.getAllHotels());
        }
        //  FILTER
        else {
            req.setAttribute("hotels", hotelDAO.searchByLocation(location));
        }

        // dropdown
        req.setAttribute("locations", hotelDAO.getAllLocations());

        req.getRequestDispatcher("index.jsp").forward(req, resp);
    }
}