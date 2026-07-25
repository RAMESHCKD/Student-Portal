/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package com.portal.dao;

import com.portal.model.Marks;
import com.portal.model.Attendance;
import java.util.*;
import java.sql.*;
import com.portal.model.Student;
import com.portal.model.Subject;
import com.portal.util.DBConnection;

public class StudentDAO {

    public Student getStudentByEmail(String email) {

        Student student = null;

        try {
            Connection con = DBConnection.getConnection();
            ensureStudentSchema(con);

            PreparedStatement ps = con.prepareStatement(
                    "SELECT * FROM students WHERE email=?"
            );

            ps.setString(1, email);

            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                student = new Student();

                student.setId(rs.getInt("id"));
                student.setName(rs.getString("name"));
                student.setEmail(rs.getString("email"));
                student.setCourse(rs.getString("course"));
                student.setSemester(rs.getString("semester"));
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return student;
    }

    public List<Marks> getMarksByStudentIdAndExam(int id, String exam) {

        List<Marks> list = new ArrayList<>();

        try {
            Connection con = DBConnection.getConnection();
            ensureMarksSchema(con);

            PreparedStatement ps = con.prepareStatement(
                    "SELECT * FROM marks WHERE student_id=? AND exam=? ORDER BY subject"
            );

            ps.setInt(1, id);
            ps.setString(2, exam);

            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                Marks m = new Marks();

                m.setSubject(rs.getString("subject"));
                m.setSemester(rs.getString("semester"));
                m.setMarks(rs.getInt("marks"));

                list.add(m);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return list;
    }

    public Attendance getAttendanceByStudentId(int id) {

        Attendance a = null;

        try {
            Connection con = DBConnection.getConnection();
            ensureAttendanceSchema(con);

            PreparedStatement ps = con.prepareStatement(
                    "SELECT SUM(total_classes) AS total_classes, SUM(attended) AS attended "
                    + "FROM attendance WHERE student_id=?"
            );

            ps.setInt(1, id);

            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                a = new Attendance();

                a.setSemester("All");
                a.setSubject("All Subjects");
                a.setTotalClasses(rs.getInt("total_classes"));
                a.setAttended(rs.getInt("attended"));
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return a;
    }

    public List<Marks> getMarksSummaryByStudentId(int id, String semester, String subject) {

        List<Marks> list = new ArrayList<>();

        try {
            Connection con = DBConnection.getConnection();
            ensureMarksSchema(con);

            String sql = "SELECT semester, subject, "
                    + "SUM(CASE WHEN exam='Mid' THEN marks ELSE 0 END) AS mid_marks, "
                    + "SUM(CASE WHEN exam='Final' THEN marks ELSE 0 END) AS final_marks "
                    + "FROM marks WHERE student_id=?";

            if (semester != null && !semester.trim().isEmpty()) {
                sql += " AND semester=?";
            }
            if (subject != null && !subject.trim().isEmpty()) {
                sql += " AND subject=?";
            }
            sql += " GROUP BY semester, subject ORDER BY semester, subject";

            PreparedStatement ps = con.prepareStatement(sql);
            int index = 1;
            ps.setInt(index++, id);
            if (semester != null && !semester.trim().isEmpty()) {
                ps.setString(index++, semester);
            }
            if (subject != null && !subject.trim().isEmpty()) {
                ps.setString(index, subject);
            }

            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                Marks m = new Marks();
                m.setSemester(rs.getString("semester"));
                m.setSubject(rs.getString("subject"));
                m.setMidTerm(rs.getInt("mid_marks"));
                m.setFinalExam(rs.getInt("final_marks"));
                list.add(m);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return list;
    }

    public List<String> getMarksSemestersByStudentId(int id) {
        List<String> semesters = new ArrayList<>();

        try {
            Connection con = DBConnection.getConnection();
            ensureMarksSchema(con);

            PreparedStatement ps = con.prepareStatement(
                    "SELECT DISTINCT semester FROM marks WHERE student_id=? ORDER BY semester"
            );
            ps.setInt(1, id);

            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                semesters.add(rs.getString("semester"));
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return semesters;
    }

    public List<Subject> getAllSubjects() {
        List<Subject> list = new ArrayList<>();

        try {
            Connection con = DBConnection.getConnection();
            ensureSubjectSchema(con);

            Statement st = con.createStatement();
            ResultSet rs = st.executeQuery("SELECT * FROM subjects ORDER BY semester, code");

            while (rs.next()) {
                Subject subject = new Subject();
                subject.setId(rs.getInt("id"));
                subject.setCode(rs.getString("code"));
                subject.setName(rs.getString("name"));
                subject.setSemester(rs.getString("semester"));
                list.add(subject);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return list;
    }

    public List<Subject> getSubjectsBySemester(String semester) {
        List<Subject> list = new ArrayList<>();

        try {
            Connection con = DBConnection.getConnection();
            ensureSubjectSchema(con);

            PreparedStatement ps = con.prepareStatement(
                    "SELECT * FROM subjects WHERE semester=? ORDER BY code"
            );
            ps.setString(1, semester);

            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                Subject subject = new Subject();
                subject.setId(rs.getInt("id"));
                subject.setCode(rs.getString("code"));
                subject.setName(rs.getString("name"));
                subject.setSemester(rs.getString("semester"));
                list.add(subject);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return list;
    }

    public List<Attendance> getAttendanceListByStudentId(int id, String semester) {

        List<Attendance> list = new ArrayList<>();

        try {
            Connection con = DBConnection.getConnection();
            ensureAttendanceSchema(con);

            PreparedStatement ps;
            if (semester == null || semester.trim().isEmpty()) {
                ps = con.prepareStatement(
                        "SELECT semester, subject, total_classes, attended FROM attendance "
                        + "WHERE student_id=? ORDER BY semester, subject"
                );
                ps.setInt(1, id);
            } else {
                ps = con.prepareStatement(
                        "SELECT semester, subject, total_classes, attended FROM attendance "
                        + "WHERE student_id=? AND semester=? ORDER BY subject"
                );
                ps.setInt(1, id);
                ps.setString(2, semester);
            }

            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                Attendance a = new Attendance();
                a.setSemester(rs.getString("semester"));
                a.setSubject(rs.getString("subject"));
                a.setTotalClasses(rs.getInt("total_classes"));
                a.setAttended(rs.getInt("attended"));
                list.add(a);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return list;
    }

    public List<String> getAttendanceSemestersByStudentId(int id) {

        List<String> semesters = new ArrayList<>();

        try {
            Connection con = DBConnection.getConnection();
            ensureAttendanceSchema(con);

            PreparedStatement ps = con.prepareStatement(
                    "SELECT DISTINCT semester FROM attendance WHERE student_id=? ORDER BY semester"
            );
            ps.setInt(1, id);

            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                semesters.add(rs.getString("semester"));
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return semesters;
    }

    public void ensureAttendanceSchema(Connection con) throws SQLException {
        ensureAttendanceColumn(con, "subject", "VARCHAR(100) NOT NULL DEFAULT 'General'");
        ensureAttendanceColumn(con, "semester", "VARCHAR(20) NOT NULL DEFAULT 'Semester 1'");
    }

    public void ensureStudentSchema(Connection con) throws SQLException {
        ensureColumn(con, "students", "semester", "VARCHAR(20) NOT NULL DEFAULT 'Semester 1'");
    }

    public void ensureMarksSchema(Connection con) throws SQLException {
        ensureColumn(con, "marks", "semester", "VARCHAR(20) NOT NULL DEFAULT 'Semester 1'");
    }

    public void ensureSubjectSchema(Connection con) throws SQLException {
        Statement st = con.createStatement();
        st.executeUpdate(
                "CREATE TABLE IF NOT EXISTS subjects ("
                + "id INT AUTO_INCREMENT PRIMARY KEY, "
                + "code VARCHAR(30) NOT NULL UNIQUE, "
                + "name VARCHAR(100) NOT NULL, "
                + "semester VARCHAR(20) NOT NULL)"
        );
    }

    private void ensureAttendanceColumn(Connection con, String columnName, String definition) throws SQLException {
        ensureColumn(con, "attendance", columnName, definition);
    }

    private void ensureColumn(Connection con, String tableName, String columnName, String definition) throws SQLException {
        PreparedStatement check = con.prepareStatement(
                "SELECT COUNT(*) FROM INFORMATION_SCHEMA.COLUMNS "
                + "WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = ? AND COLUMN_NAME = ?"
        );
        check.setString(1, tableName);
        check.setString(2, columnName);
        ResultSet rs = check.executeQuery();
        rs.next();

        if (rs.getInt(1) == 0) {
            Statement st = con.createStatement();
            st.executeUpdate("ALTER TABLE " + tableName + " ADD COLUMN " + columnName + " " + definition);
        }
    }
}
