package controller;

import dao.HotelDAO;

import databasesetup.DBConnection;
import entity.Hotel;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.sql.Connection;
import java.sql.SQLException;
import java.util.List;

@WebServlet("/userView")
public class UserViewController extends HttpServlet {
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

        // Filter hotels by location or show all        
    	String location = req.getParameter("location");
    	List<Hotel> hotels;

    	if(location == null || location.trim().isEmpty() || location.equals("all")) {
    	    hotels = hotelDAO.getAllHotels(); // first load all hotels
    	} else {
    	    hotels = hotelDAO.searchByLocation(location);
    	}

    	req.setAttribute("hotels", hotels);
    	req.setAttribute("locations", hotelDAO.getAllLocations());
    	req.getRequestDispatcher("userview.jsp").forward(req, resp);
}
}