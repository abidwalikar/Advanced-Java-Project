package servlet;

import java.io.IOException;
import java.util.List;
import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import dao.MarkDAO;
import model.StudentMark;


public class DisplayMarksServlet extends HttpServlet {

    protected void doGet(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {

        MarkDAO dao = new MarkDAO();

        List<StudentMark> list = dao.getAllMarks();

        // 🔥 DEBUG (IMPORTANT)
        System.out.println("Records fetched: " + list.size());

        req.setAttribute("data", list);

        RequestDispatcher rd = req.getRequestDispatcher("markdisplay.jsp");
        rd.forward(req, res);
    }
}