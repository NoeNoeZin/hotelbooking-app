package controller;

import java.io.IOException;
import java.sql.Connection;
import java.sql.SQLException;
import java.util.List;

import dao.HotelDAO;
import dao.UserDAO;
import databasesetup.DBConnection;
import entity.Hotel;
import entity.User;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import utility.PasswordUtility;

@WebServlet("/login")
public class LoginController extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private UserDAO userDAO;
    private Connection connection;
    private HotelDAO hotelDAO;

    @Override
    public void init() throws ServletException {
        try {
            connection = DBConnection.getConnection();
            if (connection != null) {
                userDAO = new UserDAO(connection);
                hotelDAO= new HotelDAO(connection);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        showLoginForm(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String mode = req.getParameter("mode");
        
        // mode က "login" ဆိုရင် login စစ်မယ်၊ မဟုတ်ရင် login form ပြမယ်
        if ("login".equals(mode)) {
            checkLogin(req, resp);
        } else {
            showLoginForm(req, resp);
        }
    }

 // ... (တခြား import များ အတူတူပင်ဖြစ်သည်)

    private void checkLogin(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String emailInput = req.getParameter("email");
        String passwordInput = req.getParameter("password");

        System.out.println("--- Login Debug Start ---");
        User user = userDAO.getUsersByEmail(emailInput);

        if (user != null) {
            boolean pwdSame = PasswordUtility.checkPassword(passwordInput, user.getPassword());

            if (pwdSame) {
                HttpSession session = req.getSession(true); 
                
                session.setAttribute("user", user); 
                session.setAttribute("userId", user.getId()); 
                session.setAttribute("userName", user.getUserName());
                
                String role = user.getRole().name().toLowerCase(); 
                session.setAttribute("role", role); 

                System.out.println("Login Success: Session set for User ID " + user.getId());
                System.out.println("Success! Role: " + role + " | UserID: " + user.getId());

                if ("admin".equals(role)) { 
                    System.out.println("role =" + role);
                    resp.sendRedirect("adminDashboard"); 
                } else {
                    System.out.println("role !=" + role);
                    List <Hotel> hotels= hotelDAO.getAllHotels();
                    req.setAttribute("hotels", hotels);
                    req.getRequestDispatcher("userview.jsp").forward(req, resp);
                } return; 
            } else {
                System.out.println("Login Failed: Wrong password");
            }
        } else {
            System.out.println("Login Failed: No record found");
        }

        req.setAttribute("errorMessage", "Invalid Email or Password");
        req.getRequestDispatcher("login.jsp").forward(req, resp);
    }
    private void showLoginForm(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.getRequestDispatcher("login.jsp").forward(req, resp);
    }
}