
package com.portal.model;

public class Attendance {

    private String subject;
    private String semester;
    private int totalClasses;
    private int attended;

    public String getSubject() { return subject; }
    public void setSubject(String subject) { this.subject = subject; }

    public String getSemester() { return semester; }
    public void setSemester(String semester) { this.semester = semester; }

    public int getTotalClasses() { return totalClasses; }
    public void setTotalClasses(int totalClasses) { this.totalClasses = totalClasses; }

    public int getAttended() { return attended; }
    public void setAttended(int attended) { this.attended = attended; }

    public double getPercentage() {
        if (totalClasses == 0) {
            return 0;
        }
        return (attended * 100.0) / totalClasses;
    }
}
