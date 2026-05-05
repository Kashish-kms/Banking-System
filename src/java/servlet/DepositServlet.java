package servlet;

import dao.AccountDAO;
import java.io.*;
import javax.servlet.*;
import javax.servlet.http.*;

public class DepositServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String accNo = request.getParameter("accountNumber").trim();
        double amount = Double.parseDouble(request.getParameter("amount"));

        AccountDAO dao = new AccountDAO();
        String result = dao.deposit(accNo, amount);

        request.setAttribute("message", result);
        request.setAttribute("type", result.startsWith("SUCCESS") ? "success" : "error");
        request.getRequestDispatcher("deposit.jsp").forward(request, response);
    }
}