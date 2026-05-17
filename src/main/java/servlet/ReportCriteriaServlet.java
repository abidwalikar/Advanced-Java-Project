package servlet;

import javax.servlet.annotation.WebServlet;
import javax.servlet.*;
import javax.servlet.http.*;
import java.io.IOException;
import java.sql.Date;
import dao.MarkDAO;
import model.StudentMark;

public class ReportCriteriaServlet extends HttpServlet {

    protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {

        String type = req.getParameter("type");
        String value = req.getParameter("value");

        res.sendRedirect("ReportServlet?type=" + type + "&value=" + value);
    }
}