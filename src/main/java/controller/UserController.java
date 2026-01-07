package controller;

import java.io.IOException;
import java.sql.Connection;
import java.sql.SQLException;

import dao.UserDAO;
import databasesetup.DBConnection;
import entity.User;
import entity.Role; // Role enum ကို import လုပ်ပါ
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import utility.EmailUtility;
import utility.PasswordUtility;

@WebServlet("/user")
public class UserController extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private UserDAO userDAO;
    private Connection connection;

    @Override
    public void init() throws ServletException {
        try {
            connection = DBConnection.getConnection();
            if (connection != null) {
                System.out.println(" Database Connection: SUCCESS ");
                userDAO = new UserDAO(connection);
            }
        } catch (SQLException e) {
            System.err.println("Database Connection: FAILED");
            System.err.println("Reason: " + e.getMessage()); // Error အကြောင်းရင်းကို ဒီမှာပြပါလိမ့်မယ်
            e.printStackTrace();
        }
    }  

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        showRegisterForm(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        // POST request တွေ အားလုံးကို doGet ဆီ မပို့ဘဲ switch case နဲ့ ဒီမှာ တန်းစစ်တာ ပိုသေချာပါတယ်
        String mode = req.getParameter("mode");
        if ("saveUser".equals(mode)) {
            saveUser(req, resp);
        } else {
            doGet(req, resp);
        }
    }

    private void saveUser(HttpServletRequest req, HttpServletResponse resp) throws IOException {
        String idParam = req.getParameter("id");
        String userName = req.getParameter("userName");
        String password = req.getParameter("password");
        String email = req.getParameter("email");
        String roleParam = req.getParameter("role"); // Role ကို လက်ခံပါ

        try {
            if (idParam != null && !idParam.isEmpty()) {
                // --- UPDATE EXISTING USER ---
                Long id = Long.parseLong(idParam);
                User existUser = userDAO.getUserById(id);
                
                // Password logic
                boolean pwdSame = PasswordUtility.checkPassword(password, existUser.getPassword());
                String finalPassword = pwdSame ? existUser.getPassword() : PasswordUtility.hashPassword(password);

                // Role အတွက် Update မှာပါခဲ့ရင် သုံးမယ်၊ မပါရင် အဟောင်းသုံးမယ်
                Role finalRole = (roleParam != null) ? Role.valueOf(roleParam.toUpperCase()) : existUser.getRole();

                User user = new User(id, userName, finalPassword,email, finalRole);

                if (userDAO.updateUser(user)) {
                    resp.sendRedirect("index.jsp?updateStatus=true");
                } else {
                    resp.sendRedirect("edit.jsp?status=false");
                }

            } else {
                // --- NEW USER REGISTRATION ---
                // JSP ကလာတဲ့ Role ကို Enum ပြောင်းပါ
                Role role = Role.USER; // default
                if (roleParam != null) {
                    role = Role.valueOf(roleParam.toUpperCase());
                }

                User newUser = new User(null, userName,PasswordUtility.hashPassword(password), email, role);
                
                if (userDAO.saveUser(newUser)) {
                    resp.sendRedirect("login.jsp?registerStatus=true");
                } else {
                    resp.sendRedirect("register.jsp?error=fail");
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
            resp.sendRedirect("register.jsp?error=exception");
        }
    }
    private void showRegisterForm(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.getRequestDispatcher( "register.jsp").forward(req, resp);
    }
}