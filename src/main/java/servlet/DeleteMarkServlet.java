package servlet;

import javax.servlet.annotation.WebServlet;
import javax.servlet.*;
import javax.servlet.http.*;
import java.io.IOException;
import java.sql.Date;
import dao.MarkDAO;
import model.StudentMark;

public class DeleteMarkServlet extends HttpServlet {

    protected void doGet(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {

        int id = Integer.parseInt(req.getParameter("id"));
        new MarkDAO().deleteMark(id);

        res.sendRedirect("DisplayMarksServlet");
    }
}