package servlet;

import javax.servlet.annotation.WebServlet;
import javax.servlet.*;
import javax.servlet.http.*;
import java.io.IOException;
import java.util.List;

import dao.MarkDAO;
import model.StudentMark;


public class ReportServlet extends HttpServlet {

    protected void doGet(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {

        String type = req.getParameter("type");
        String value = req.getParameter("value");

        MarkDAO dao = new MarkDAO();
        List<StudentMark> list = null;

        try {

            if (type != null && value != null) {

                if (type.equals("marks")) {
                    int marks = Integer.parseInt(value);
                    list = dao.getMarksAbove(marks);

                } else if (type.equals("subject")) {
                    list = dao.getBySubject(value);

                } else if (type.equals("top")) {
                    int n = Integer.parseInt(value);
                    list = dao.getTopStudents(n);
                }
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        req.setAttribute("data", list);

        RequestDispatcher rd = req.getRequestDispatcher("report_result.jsp");
        rd.forward(req, res);
    }
}