package com.unimanage.servlet;

import com.unimanage.dao.*;
import com.unimanage.util.SessionUtil;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.time.LocalDate;

public class TeacherServlet extends HttpServlet {
    
    private final AttendanceDAO attendanceDAO = new AttendanceDAO();
    private final GradeDAO gradeDAO = new GradeDAO();

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        String path = request.getServletPath();
        String teacherReg = SessionUtil.getUserId(request);
        
        try {
            if (path.contains("markAttendance")) {
                markAttendance(request, response, teacherReg);
            } else if (path.contains("submitGrade")) {
                submitGrade(request, response, teacherReg);
            } else {
                response.sendRedirect("dashboard.jsp");
            }
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("dashboard.jsp?error=" + e.getMessage());
        }
    }
    
    private void markAttendance(HttpServletRequest request, HttpServletResponse response, String teacherReg) throws Exception {
        String courseCode = request.getParameter("courseCode");
        String dateStr = request.getParameter("date");
        LocalDate date = LocalDate.parse(dateStr);
        
        String[] studentRegs = request.getParameterValues("studentReg");
        String[] statuses = request.getParameterValues("status");
        
        if (studentRegs != null && statuses != null) {
            for (int i = 0; i < studentRegs.length; i++) {
                attendanceDAO.markAttendance(studentRegs[i], courseCode, date, statuses[i], teacherReg);
            }
        }
        
        response.sendRedirect("mark-attendance.jsp?message=Attendance marked successfully&courseCode=" + courseCode);
    }
    
    private void submitGrade(HttpServletRequest request, HttpServletResponse response, String teacherReg) throws Exception {
        String courseCode = request.getParameter("courseCode");
        String studentReg = request.getParameter("studentReg");
        String grade = request.getParameter("grade");
        double marks = Double.parseDouble(request.getParameter("marks"));
        
        gradeDAO.insertOrUpdate(studentReg, courseCode, grade, marks, teacherReg);
        
        response.sendRedirect("submit-grades.jsp?message=Grade submitted successfully&courseCode=" + courseCode);
    }
}
