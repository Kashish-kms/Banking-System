package servlet;

import dao.AccountDAO;
import model.Account;
import java.io.*;
import javax.servlet.*;
import javax.servlet.http.*;

public class AccountInfoServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String accNo = request.getParameter("accountNumber").trim();
        AccountDAO dao = new AccountDAO();
        Account acc = dao.getAccount(accNo);

        if (acc != null) {
            request.setAttribute("account", acc);
        } else {
            request.setAttribute("message", "Account not found.");
        }
        request.getRequestDispatcher("accountInfo.jsp").forward(request, response);
    }
}