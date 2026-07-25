
package com.portal.model;

public class Marks {

    private String subject;
    private String semester;
    private int marks;
    private int midTerm;
    private int finalExam;

    public String getSubject() { return subject; }
    public void setSubject(String subject) { this.subject = subject; }

    public String getSemester() { return semester; }
    public void setSemester(String semester) { this.semester = semester; }

    public int getMarks() { return marks; }
    public void setMarks(int marks) { this.marks = marks; }

    public int getMidTerm() { return midTerm; }
    public void setMidTerm(int midTerm) { this.midTerm = midTerm; }

    public int getFinalExam() { return finalExam; }
    public void setFinalExam(int finalExam) { this.finalExam = finalExam; }

    public int getTotal() { return midTerm + finalExam; }
}
