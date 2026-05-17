package model;

import java.sql.Date;

public class StudentMark {

    private int studentID;
    private String studentName;
    private String subject;
    private int marks;
    private Date examDate;

    // Getters
    public int getStudentID() { return studentID; }
    public String getStudentName() { return studentName; }
    public String getSubject() { return subject; }
    public int getMarks() { return marks; }
    public Date getExamDate() { return examDate; }

    // Setters
    public void setStudentID(int studentID) { this.studentID = studentID; }
    public void setStudentName(String studentName) { this.studentName = studentName; }
    public void setSubject(String subject) { this.subject = subject; }
    public void setMarks(int marks) { this.marks = marks; }
    public void setExamDate(Date examDate) { this.examDate = examDate; }
}