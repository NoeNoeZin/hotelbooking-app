package controller;

import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/viewCart")
public class ViewCartController extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        // JSP ကို တိုက်ရိုက်မသွားဘဲ ဒီ Controller URL ကနေ သွားပါမယ်
        req.getRequestDispatcher("viewCart.jsp").forward(req, resp);
    }
}