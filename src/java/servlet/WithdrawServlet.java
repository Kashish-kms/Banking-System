package servlet;

import dao.AccountDAO;
import java.io.*;
import javax.servlet.*;
import javax.servlet.http.*;

public class WithdrawServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String accNo = request.getParameter("accountNumber").trim();
        double amount = Double.parseDouble(request.getParameter("amount"));

        AccountDAO dao = new AccountDAO();
        String result = dao.withdraw(accNo, amount);

        request.setAttribute("message", result);
        request.setAttribute("type", result.startsWith("SUCCESS") ? "success" : "error");
        request.getRequestDispatcher("withdraw.jsp").forward(request, response);
    }
}