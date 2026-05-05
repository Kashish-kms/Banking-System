package servlet;

import dao.AccountDAO;
import java.io.*;
import javax.servlet.*;
import javax.servlet.http.*;

public class CreateAccountServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String accountNumber = request.getParameter("accountNumber").trim();
String holderName = request.getParameter("holderName").trim();
double initialDeposit = Double.parseDouble(request.getParameter("initialDeposit"));
double dailyLimit = Double.parseDouble(request.getParameter("dailyLimit"));

AccountDAO dao = new AccountDAO();
String accNo = dao.createAccount(accountNumber, holderName, initialDeposit, dailyLimit);

        if (accNo != null) {
            request.setAttribute("message", "Account created! Account Number: " + accNo);
            request.setAttribute("type", "success");
        } else {
            request.setAttribute("message", "Failed to create account.");
            request.setAttribute("type", "error");
        }
        request.getRequestDispatcher("createAccount.jsp").forward(request, response);
    }
}