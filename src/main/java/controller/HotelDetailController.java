package controller;

import dao.HotelDAO;
import dao.RoomDAO;
import databasesetup.DBConnection;
import entity.Hotel;
import entity.Room;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.sql.Connection;
import java.sql.SQLException;
import java.util.List;

@WebServlet("/hotelDetail")
public class HotelDetailController extends HttpServlet {

    /**
	 * 
	 */
	private static final long serialVersionUID = 1L;
	private Connection connection;
    private RoomDAO roomDAO;
    private HotelDAO hotelDAO;

    @Override
    public void init() throws ServletException {
        try {
            connection = DBConnection.getConnection();
            if (connection != null) {
                roomDAO= new RoomDAO(connection);
                hotelDAO= new HotelDAO(connection);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }

	protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        String hotelIdParam = req.getParameter("hotelId");
        if (hotelIdParam != null) {
            int hotelId = Integer.parseInt(hotelIdParam);

            Hotel hotel = hotelDAO.getHotelById(hotelId);
            List<Room> rooms = roomDAO.getRoomsByHotelId(hotelId);

            req.setAttribute("hotel", hotel);
            req.setAttribute("rooms", rooms);

            req.getRequestDispatcher("hotelDetail.jsp").forward(req, resp);
        } else {
            resp.sendRedirect("index");
        }
    }
}