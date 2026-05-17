package dao;

import java.sql.*;
import java.util.*;
import model.StudentMark;

public class MarkDAO {

    // ADD
    public void addMark(StudentMark sm) {
        try {
            Connection con = DBConnection.getConnection();

            String sql = "INSERT INTO StudentMarks VALUES (?,?,?,?,?)";
            PreparedStatement ps = con.prepareStatement(sql);

            ps.setInt(1, sm.getStudentID());
            ps.setString(2, sm.getStudentName());
            ps.setString(3, sm.getSubject());
            ps.setInt(4, sm.getMarks());
            ps.setDate(5, sm.getExamDate());

            int i = ps.executeUpdate();
            System.out.println("Inserted rows = " + i);

            con.close();

        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    // DISPLAY
    public List<StudentMark> getAllMarks() {
        List<StudentMark> list = new ArrayList<>();

        try {
            Connection con = DBConnection.getConnection();

            PreparedStatement ps = con.prepareStatement("SELECT * FROM StudentMarks");
            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                StudentMark sm = new StudentMark();

                sm.setStudentID(rs.getInt("StudentID"));
                sm.setStudentName(rs.getString("StudentName"));
                sm.setSubject(rs.getString("Subject"));
                sm.setMarks(rs.getInt("Marks"));
                sm.setExamDate(rs.getDate("ExamDate"));

                list.add(sm);
            }

            System.out.println("Total records fetched = " + list.size());

            con.close();

        } catch (Exception e) {
            e.printStackTrace();
        }

        return list;
    }

    // DELETE
    public void deleteMark(int id) {
        try {
            Connection con = DBConnection.getConnection();

            PreparedStatement ps = con.prepareStatement(
                "DELETE FROM StudentMarks WHERE StudentID=?"
            );

            ps.setInt(1, id);
            ps.executeUpdate();

            con.close();

        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    // UPDATE
    public void updateMark(StudentMark sm) {
        try {
            Connection con = DBConnection.getConnection();

            PreparedStatement ps = con.prepareStatement(
                "UPDATE StudentMarks SET StudentName=?, Subject=?, Marks=?, ExamDate=? WHERE StudentID=?"
            );

            ps.setString(1, sm.getStudentName());
            ps.setString(2, sm.getSubject());
            ps.setInt(3, sm.getMarks());
            ps.setDate(4, sm.getExamDate());
            ps.setInt(5, sm.getStudentID());

            ps.executeUpdate();

            con.close();

        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    // 🔥 REPORT METHODS

    // Marks Above
    public List<StudentMark> getMarksAbove(int marks) {
        List<StudentMark> list = new ArrayList<>();

        try {
            Connection con = DBConnection.getConnection();

            PreparedStatement ps = con.prepareStatement(
                "SELECT * FROM StudentMarks WHERE Marks > ?"
            );

            ps.setInt(1, marks);
            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                StudentMark sm = new StudentMark();

                sm.setStudentID(rs.getInt("StudentID"));
                sm.setStudentName(rs.getString("StudentName"));
                sm.setSubject(rs.getString("Subject"));
                sm.setMarks(rs.getInt("Marks"));
                sm.setExamDate(rs.getDate("ExamDate"));

                list.add(sm);
            }

            con.close();

        } catch (Exception e) {
            e.printStackTrace();
        }

        return list;
    }

    // By Subject
    public List<StudentMark> getBySubject(String subject) {
        List<StudentMark> list = new ArrayList<>();

        try {
            Connection con = DBConnection.getConnection();

            PreparedStatement ps = con.prepareStatement(
                "SELECT * FROM StudentMarks WHERE Subject=?"
            );

            ps.setString(1, subject);
            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                StudentMark sm = new StudentMark();

                sm.setStudentID(rs.getInt("StudentID"));
                sm.setStudentName(rs.getString("StudentName"));
                sm.setSubject(rs.getString("Subject"));
                sm.setMarks(rs.getInt("Marks"));
                sm.setExamDate(rs.getDate("ExamDate"));

                list.add(sm);
            }

            con.close();

        } catch (Exception e) {
            e.printStackTrace();
        }

        return list;
    }

    // Top Students
    public List<StudentMark> getTopStudents(int n) {
        List<StudentMark> list = new ArrayList<>();

        try {
            Connection con = DBConnection.getConnection();

            PreparedStatement ps = con.prepareStatement(
                "SELECT * FROM StudentMarks ORDER BY Marks DESC LIMIT ?"
            );

            ps.setInt(1, n);
            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                StudentMark sm = new StudentMark();

                sm.setStudentID(rs.getInt("StudentID"));
                sm.setStudentName(rs.getString("StudentName"));
                sm.setSubject(rs.getString("Subject"));
                sm.setMarks(rs.getInt("Marks"));
                sm.setExamDate(rs.getDate("ExamDate"));

                list.add(sm);
            }

            con.close();

        } catch (Exception e) {
            e.printStackTrace();
        }

        return list;
    }
}