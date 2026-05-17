package servlet;

import javax.servlet.annotation.WebServlet;
import javax.servlet.*;
import javax.servlet.http.*;
import java.io.IOException;
import java.sql.Date;

import dao.MarkDAO;
import model.StudentMark;


public class AddMarkServlet extends HttpServlet {

    protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {

        System.out.println("AddMarkServlet called");

        StudentMark sm = new StudentMark();

        sm.setStudentID(Integer.parseInt(req.getParameter("id")));
        sm.setStudentName(req.getParameter("name"));
        sm.setSubject(req.getParameter("subject"));
        sm.setMarks(Integer.parseInt(req.getParameter("marks")));
        sm.setExamDate(Date.valueOf(req.getParameter("date")));

        new MarkDAO().addMark(sm);

        res.sendRedirect("DisplayMarksServlet");
    }
}